From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP 7.4
Date: Wed, 06 Nov 2019 10:11:06 +0000
Message-ID: <72780.c550240805@nixpkgs.nixlore.dev>
In-Reply-To: <72780@nixpkgs.nixlore.dev>
References: <72780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72780#issuecomment-550240805
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error with libmysqlclient
```
/build/php-7.4.0RC5/ext/mysqli/php_mysqli_structs.h:57:10: fatal error: my_global.h: No such file or directory
 #include <my_global.h>
          ^~~~~~~~~~~~~
```
with mysqlnd
```
/build/php-7.4.0RC5/ext/mysqli/mysqli.c:696:22: error: operator '>' has no left operand
 #if MYSQL_VERSION_ID > 50110 || defined(MYSQLI_USE_MYSQLND)
                      ^
/build/php-7.4.0RC5/ext/mysqli/mysqli.c:700:22: error: operator '>' has no left operand
 #if MYSQL_VERSION_ID > 50605 || defined(MYSQLI_USE_MYSQLND)
                      ^
/build/php-7.4.0RC5/ext/mysqli/mysqli.c:717:23: error: operator '>=' has no left operand
 #if (MYSQL_VERSION_ID >= 50611 && defined(CLIENT_CAN_HANDLE_EXPIRED_PASSWORDS)) || defined(MYSQLI_USE_MYSQLND)
                       ^~
/build/php-7.4.0RC5/ext/mysqli/mysqli.c:738:22: error: operator '>' has no left operand
 #if MYSQL_VERSION_ID > 50003 || defined(MYSQLI_USE_MYSQLND)
                      ^
/build/php-7.4.0RC5/ext/mysqli/mysqli.c:746:22: error: operator '>' has no left operand
 #if MYSQL_VERSION_ID > 50007 || defined(MYSQLI_USE_MYSQLND)
                      ^
/build/php-7.4.0RC5/ext/mysqli/mysqli.c:766:22: error: operator '>' has no left operand
 #if MYSQL_VERSION_ID > 50001 || defined(MYSQLI_USE_MYSQLND)
                      ^
/build/php-7.4.0RC5/ext/mysqli/mysqli.c:770:23: error: operator '>' has no left operand
 #if (MYSQL_VERSION_ID > 51122 && MYSQL_VERSION_ID < 60000) || (MYSQL_VERSION_ID > 60003) || defined(MYSQLI_USE_MYSQLND)
                       ^
/build/php-7.4.0RC5/ext/mysqli/mysqli.c:803:22: error: operator '>' has no left operand
 #if MYSQL_VERSION_ID > 50002 || defined(MYSQLI_USE_MYSQLND)
```
