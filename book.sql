create database btvn;

use btvn;

create table author(
author_id int primary key auto_increment,
full_name char(50) not null,
birth_year date,
nationality char(50)
);

create table book(
id int primary key auto_increment,
book_name char(50) not null,
category char(50) not null,
author_id int,
price decimal(10,2) not null check(price>0),
publish_year year,

foreign key(author_id) references author(author_id)
);

create table custommer(
id int auto_increment primary key,
full_name char(50) not null,
email char(50) not null unique,
phone int  not null unique,
registration_date datetime default current_timestamp
);

