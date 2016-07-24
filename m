From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql: adding option to create databases and users
Date: Sun, 24 Jul 2016 21:17:20 +0000
Message-ID: <6963.c234802959@nixpkgs.nixlore.dev>
In-Reply-To: <6963@nixpkgs.nixlore.dev>
References: <6963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6963#issuecomment-234802959
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i looked at the current implementation. it is good when you have one database per user but most of the time a user has multiple databases.

for manual configuration i use this:

```
CREATE USER 'user1'@'%' IDENTIFIED BY 'password';
GRANT ALL PRIVILEGES ON `user1\_%`.* TO 'user1'@'%';
FLUSH PRIVILEGES;
CREATE DATABASE user1_db1 CHARACTER SET utf8 COLLATE utf8_general_ci;
CREATE DATABASE user1_db2 CHARACTER SET utf8 COLLATE utf8_general_ci;
```

it would be good if that is possible.

we may call this option `users` instead of `databases` so a user can have access to multiple databases and multiple users can have access to the same database:

```
users = [
  { name = "user1"; host = "localhost"; password = "mysecret"; databases = ["db1" "wordpress"]; };
  { name = "user2"; host = "%"; password = "mysecret"; databases = ["wordpress" "user2\_%"]; };
];
```

what do you think?
