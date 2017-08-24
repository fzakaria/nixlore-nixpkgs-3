From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysqlBackup don't work with default settings
Date: Thu, 24 Aug 2017 13:08:12 +0000
Message-ID: <24728.c324629640@nixpkgs.nixlore.dev>
In-Reply-To: <24728@nixpkgs.nixlore.dev>
References: <24728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24728#issuecomment-324629640
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A nice way to solve the user login problem would be to use [unix socket authentication](https://mariadb.com/kb/en/mariadb/unix_socket-authentication-plugin/), I think, which would not need a password or a `my.cnf` file.

One could have a special `backup` unix user, that is authenticated via socket authentication, and then allowed to read all databases for dumping them, with SQL commands like this:
```
INSTALL PLUGIN unix_socket SONAME 'auth_socket';                                                                                                                                        

CREATE USER 'backup'@'localhost' IDENTIFIED VIA unix_socket;
GRANT  SELECT, LOCK TABLES ON *.* TO 'backup'@'localhost';
```

Maybe I'll find the time some day to create a proper fix for this.
