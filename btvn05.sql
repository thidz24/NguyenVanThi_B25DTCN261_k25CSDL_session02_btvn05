create database shopee_pay;
use shopee_pay;
create table e_wallet(
	walletId int primary key,
    userId int not null,
    balance decimal (15,2) not null default 0 check(balance >=0),
	userName varchar(30) not null,
    email varchar(100) unique
);

create table transactions(
	transactionId int auto_increment primary key,
    walletId int not null,
    amount decimal (15,2) not null check(amount >0),
    foreign key (walletId) references e_wallet(wallet_id)		
)