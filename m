From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found database may provide useless suggestions
Date: Sat, 17 Jun 2017 08:40:17 +0000
Message-ID: <26661.c309202256@nixpkgs.nixlore.dev>
In-Reply-To: <26661@nixpkgs.nixlore.dev>
References: <26661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26661#issuecomment-309202256
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for `rcmysql` in particular, it might be better to redirect the symlink.
```
$ nix-build -Q -A mariadb.all
/nix/store/blx7rpirxqmdxvhm89rq5nsrcg934j5a-mariadb-10.1.21
$ ls -l ./result/bin/rcmysql
lrwxrwxrwx 1 root root 22 Jan  1  1970 ./result/bin/rcmysql -> etc/mysql/init.d/mysql
$ ls -l ./result/etc/mysql/init.d/mysql 
-r-xr-xr-x 1 root root 12627 Jan  1  1970 ./result/etc/mysql/init.d/mysql
```
EDIT: I would've done it myself, but I know nothing about running a mysql/mariadb service.
