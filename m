From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bring hostname into scope needed by mysql_install_db
Date: Mon, 07 Sep 2015 15:23:40 +0000
Message-ID: <9696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9696
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the following in my journal when starting the mysql service:

```
mysql-pre-start[11129]: /nix/store/ap9mvgy8i7gxfws9scncnzf0q1l2d9m2-mariadb-10.0.21/bin/mysql_install_db: line 340: hostname: command not found
mysql-pre-start[11129]: WARNING: The host '' could not be looked up with resolveip.
mysql-pre-start[11129]: This probably means that your libc libraries are not 100 % compatible
mysql-pre-start[11129]: with this binary MariaDB version. The MariaDB daemon, mysqld, should work
mysql-pre-start[11129]: normally with the exception that host name resolving will not work.
mysql-pre-start[11129]: This means that you should use IP addresses instead of hostnames
mysql-pre-start[11129]: when specifying MariaDB privileges !
```

Adding nettools to the path fixes this. It might be cleaner to wrap mysql_install_db into a script that sets the PATH but this was the quickest fix I could come up with.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9696
base-commit: a030a7284e13297140b7d078029407f7a6f27b58
