#Imported table used_cars
#1.
Select count(*) from used_cars;

#2.
describe used_cars;

#
SELECT price FROM used_cars LIMIT 10;

#4 price column
UPDATE used_cars
SET price = REPLACE(price, '$', '');

UPDATE used_cars
SET price = REPLACE(price, ',', '');

Alter table used_cars
modify price float;

#milage column
SELECT milage FROM used_cars LIMIT 10;

UPDATE used_cars
SET milage = REPLACE(milage, ',', '');

UPDATE used_cars
SET milage = REPLACE(milage, ' mi.', '');

ALTER TABLE used_cars
MODIFY milage INT;

# adding column car age
ALTER TABLE used_cars ADD car_age INT;

UPDATE used_cars
SET car_age = 2026 - model_year;
select car_age from used_cars;

SELECT DISTINCT accident FROM used_cars;

#Adding a column accident_flag
ALTER TABLE used_cars ADD accident_flag INT;

UPDATE used_cars
SET accident_flag = CASE
    WHEN accident = 'At least 1 accident or damage reported' THEN 1
    ELSE 0
END;

Select accident_flag from used_cars;

#create a professional view

CREATE VIEW used_cars_clean AS
SELECT 
    brand,
    model,
    model_year,
    car_age,
    milage,
    fuel_type,
    transmission,
    accident_flag,
    price
FROM used_cars; 

#Average car price
SELECT ROUND(AVG(price),2) AS avg_price
FROM used_cars;

#Total number of cars
SELECT COUNT(*) AS total_cars
FROM used_cars;

#min and max price
SELECT 
    MIN(price) AS lowest_price,
    MAX(price) AS highest_price
FROM used_cars;

# no. of cars by fuel type
SELECT fuel_type, COUNT(*) AS total_cars
FROM used_cars
GROUP BY fuel_type
ORDER BY total_cars DESC;

#average price by transmission

Select transmission, round(avg(price),2) as average_price from used_cars
group by transmission;


#average milage by brand

select brand, round(avg(milage),2) from used_cars
group by brand; 

#price category
SELECT brand, model, price,
       CASE 
           WHEN price < 10000 THEN 'Budget'
           WHEN price BETWEEN 10000 AND 30000 THEN 'Mid-Range'
           ELSE 'Premium'
       END AS price_category
FROM used_cars;

#top 5 brands with highest avg price

select brand, avg(price) from used_cars
group by brand
order by avg(price) desc
limit 5;

#avg price by model year
select model_year,Round(avg(price),2) as 'avgprice'
from used_cars group by model_year
order by avg(price) desc;

# accident Vs non accident cars
select accident , count(*) from used_cars
group by accident;

#cars with clean title
 
 select brand, model, price from used_cars 
 where clean_title = 'Yes';
 