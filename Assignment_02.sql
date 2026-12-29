Assignment 2

1.
SELECT first_name, last_name, email, COUNT(*) AS count_customers
FROM customer
GROUP BY first_name, last_name, email
HAVING COUNT(*) > 1;

2.
SELECT title, description,
LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description),'a','')) AS a_count
FROM film;

3.
SELECT title,
LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description),'a','')) AS a_count,
LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description),'e','')) AS e_count,
LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description),'i','')) AS i_count,
LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description),'o','')) AS o_count,
LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description),'u','')) AS u_count
FROM film;

4.
4.1)
SELECT customer_id, YEAR(payment_date) AS year_num,
MONTH(payment_date) AS month_num, SUM(amount) AS total_payment
FROM payment
GROUP BY customer_id, YEAR(payment_date), MONTH(payment_date)
ORDER BY customer_id, year_num, month_num;

4.2)

SELECT customer_id, YEAR(payment_date) AS year_num,
SUM(amount) AS total_payment
FROM payment
GROUP BY customer_id, YEAR(payment_date)
ORDER BY customer_id, year_num;

4.3)

SELECT customer_id, YEARWEEK(payment_date,3) AS week_num,
SUM(amount) AS total_payment
FROM payment
GROUP BY customer_id, YEARWEEK(payment_date,3)
ORDER BY customer_id, week_num;

5.
SELECT CASE
WHEN DAY(LAST_DAY('2026-02-01')) = 29 THEN 'Leap Year'
ELSE 'Not a Leap Year'
END AS result;

6.
SELECT CURDATE() AS today,
DATEDIFF(CONCAT(YEAR(CURDATE()),'-12-31'),CURDATE()) AS remaining_days;

7.

SELECT payment_date,
CONCAT('Q',QUARTER(payment_date)) AS quarter_num
FROM payment;


