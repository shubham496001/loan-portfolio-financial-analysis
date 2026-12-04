CREATE DATABASE loan_analytics;

USE loan_analytics;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    employment_type VARCHAR(30),
    monthly_income DECIMAL(12,2)
);

CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    application_date DATE,
    loan_amount DECIMAL(12,2),
    approved_amount DECIMAL(12,2),
    interest_rate DECIMAL(5,2),
    loan_tenure INT,
    loan_status VARCHAR(20),
    loan_type VARCHAR(30),
    disbursement_date DATE,

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

CREATE TABLE repayments (
    repayment_id INT PRIMARY KEY,
    loan_id INT,
    due_date DATE,
    amount_due DECIMAL(12,2),
    amount_paid DECIMAL(12,2),
    payment_date DATE,
    payment_status VARCHAR(20),

    FOREIGN KEY (loan_id)
    REFERENCES loans(loan_id)
);

show tables;
select * from customers;
select * from repayments;
select * from loans;

INSERT INTO customers
(customer_id, customer_name, age, gender, city,
 employment_type, monthly_income)
VALUES
(101, 'Rahul Sharma', 28, 'Male', 'Raipur', 'Salaried', 45000),
(102, 'Priya Verma', 32, 'Female', 'Bilaspur', 'Salaried', 55000),
(103, 'Amit Patel', 35, 'Male', 'Bhopal', 'Self-employed', 65000),
(104, 'Sneha Gupta', 26, 'Female', 'Indore', 'Salaried', 38000),
(105, 'Rohit Singh', 40, 'Male', 'Nagpur', 'Self-employed', 80000),
(106, 'Neha Jain', 29, 'Female', 'Raipur', 'Salaried', 50000),
(107, 'Vikas Yadav', 31, 'Male', 'Bilaspur', 'Salaried', 42000),
(108, 'Anjali Mehta', 34, 'Female', 'Bhopal', 'Self-employed', 70000),
(109, 'Karan Das', 25, 'Male', 'Indore', 'Salaried', 35000),
(110, 'Pooja Sahu', 38, 'Female', 'Nagpur', 'Salaried', 60000);

select * from customers;

INSERT INTO loans
(loan_id, customer_id, application_date, loan_amount,
 approved_amount, interest_rate, loan_tenure,
 loan_status, loan_type, disbursement_date)
VALUES
(1001, 101, '2025-01-05', 200000, 200000, 12.5, 24, 'Approved', 'Personal', '2025-01-10'),
(1002, 102, '2025-01-12', 500000, 500000, 10.5, 36, 'Approved', 'Home', '2025-01-18'),
(1003, 103, '2025-02-01', 300000, 300000, 13.0, 24, 'Approved', 'Vehicle', '2025-02-07'),
(1004, 104, '2025-02-15', 150000, NULL, NULL, 12, 'Rejected', 'Personal', NULL),
(1005, 105, '2025-03-01', 800000, 750000, 11.0, 48, 'Approved', 'Home', '2025-03-08'),
(1006, 106, '2025-03-12', 250000, 250000, 12.0, 24, 'Approved', 'Personal', '2025-03-20'),
(1007, 107, '2025-04-05', 180000, NULL, NULL, 18, 'Rejected', 'Personal', NULL),
(1008, 108, '2025-04-15', 400000, 400000, 13.5, 36, 'Approved', 'Vehicle', '2025-04-22'),
(1009, 109, '2025-05-01', 100000, 100000, 14.0, 12, 'Approved', 'Personal', '2025-05-05'),
(1010, 110, '2025-05-10', 600000, 600000, 10.0, 48, 'Approved', 'Home', '2025-05-17');

select * from loans;

INSERT INTO repayments
(repayment_id, loan_id, due_date, amount_due,
 amount_paid, payment_date, payment_status)
VALUES

-- Loan 1001
(1, 1001, '2025-02-10', 9500, 9500, '2025-02-09', 'Paid'),
(2, 1001, '2025-03-10', 9500, 9500, '2025-03-10', 'Paid'),

-- Loan 1002
(3, 1002, '2025-02-18', 16200, 16200, '2025-02-17', 'Paid'),
(4, 1002, '2025-03-18', 16200, 16200, '2025-03-18', 'Paid'),

-- Loan 1003
(5, 1003, '2025-03-07', 14300, 14300, '2025-03-12', 'Paid'),
(6, 1003, '2025-04-07', 14300, 7000, '2025-04-10', 'Partial'),

-- Loan 1005
(7, 1005, '2025-04-08', 19400, 19400, '2025-04-08', 'Paid'),
(8, 1005, '2025-05-08', 19400, 0, NULL, 'Unpaid'),

-- Loan 1006
(9, 1006, '2025-04-20', 11800, 11800, '2025-04-19', 'Paid'),
(10, 1006, '2025-05-20', 11800, 11800, '2025-05-20', 'Paid'),

-- Loan 1008
(11, 1008, '2025-05-22', 13600, 13600, '2025-05-22', 'Paid'),
(12, 1008, '2025-06-22', 13600, 5000, '2025-06-28', 'Partial'),

-- Loan 1009
(13, 1009, '2025-06-05', 9000, 9000, '2025-06-04', 'Paid'),
(14, 1009, '2025-07-05', 9000, 0, NULL, 'Unpaid'),

-- Loan 1010
(15, 1010, '2025-06-17', 15200, 15200, '2025-06-16', 'Paid'),
(16, 1010, '2025-07-17', 15200, 15200, '2025-07-17', 'Paid');

select * from repayments;

select count(*) from loans;
select count(*) from repayments;
select count(*) from customers;

SELECT
    l.loan_id,
    c.customer_name,
    c.city,
    l.loan_amount,
    l.approved_amount,
    l.loan_status
FROM loans l
JOIN customers c
ON l.customer_id = c.customer_id;

SELECT
    l.loan_id,
    c.customer_name,
    r.amount_due,
    r.amount_paid,
    r.payment_status
FROM customers c
JOIN loans l
ON c.customer_id = l.customer_id
JOIN repayments r
ON l.loan_id = r.loan_id;

select * from customers;

-- Data Cleaning
-- Check duplicate customer records
SELECT customer_id, COUNT(*) AS total
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- No Duplicates found here.

-- Checking missing customer information
SELECT *
FROM customers
WHERE customer_name IS NULL
   OR city IS NULL
   OR monthly_income IS NULL;
   
-- Checking invalid monthly income
SELECT *
FROM customers
WHERE monthly_income <= 0;

-- Checking incorrect loan amounts
SELECT *
FROM loans
WHERE loan_amount <= 0
   OR approved_amount > loan_amount;
   
-- Checking inconsistent loan status
SELECT *
FROM loans
WHERE loan_status NOT IN ('Approved', 'Rejected');

-- Checking repayment discrepancies
SELECT *
FROM repayments
WHERE amount_paid > amount_due
   OR amount_paid < 0
   OR amount_due <= 0;
-- A rejected loan should not have an approved amount or disbursement date in our dataset.   
SELECT *
FROM loans
WHERE loan_status = 'Rejected'
AND (
    approved_amount IS NOT NULL
    OR disbursement_date IS NOT NULL
);

-- Calculate financial KPIs
-- Total loan applications

SELECT COUNT(*) AS total_applications
FROM loans;

-- Total approved applications
SELECT COUNT(*) AS approved_loans
FROM loans
WHERE loan_status = 'Approved';

-- Total rejected applications
SELECT COUNT(*) AS rejected_loans
FROM loans
WHERE loan_status = 'Rejected';

-- Loan approval rate
SELECT
ROUND(
    SUM(CASE WHEN loan_status = 'Approved'
    THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
) AS approval_rate
FROM loans;

-- Total loan amount disbursed
SELECT SUM(approved_amount) AS total_disbursed
FROM loans
WHERE loan_status = 'Approved';

-- Total outstanding repayment amount
SELECT
SUM(amount_due - amount_paid) AS outstanding_amount
FROM repayments;

SELECT * FROM customers;
SELECT * FROM loans;
SELECT * FROM repayments;
