SELECT * FROM mydata;

SELECT *
FROM mydata
WHERE UnitPrice > 2.5;

SELECT *
FROM mydata
ORDER BY Description DESC;

SELECT InvoiceNo, SUM(UnitPrice) AS total_spent
FROM mydata
GROUP BY InvoiceNo;

SELECT AVG(UnitPrice) AS avg_order_value
FROM mydata;

SELECT c.Description, o.InvoiceNo, o.UnitPrice
FROM data c
INNER JOIN mydata o
ON c.Description = o.Description;

SELECT c.InvoiceNo, o.UnitPrice
FROM data c
LEFT JOIN mydata o
ON c.Description = o.Description;

SELECT Description
FROM data
WHERE InvoiceNo IN (
    SELECT InvoiceNo
    FROM mydata
    GROUP BY InvoiceNo
    HAVING SUM(UnitPrice) >
        (SELECT AVG(UnitPrice) FROM mydata)
);

CREATE VIEW v_sales AS
SELECT Description, UnitPrice
FROM mydata;

select * from v_sales;

CREATE INDEX idx_data
ON mydata(InvoiceNo);






