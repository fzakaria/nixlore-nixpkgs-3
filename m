From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mariadb failing on darwin
Date: Thu, 11 Jun 2015 19:34:40 +0000
Message-ID: <8155.c111254672@nixpkgs.nixlore.dev>
In-Reply-To: <8155@nixpkgs.nixlore.dev>
References: <8155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8155#issuecomment-111254672
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I get to

```
Scanning dependencies of target mysql
[ 88%] Building CXX object client/CMakeFiles/mysql.dir/completion_hash.cc.o
[ 88%] Building CXX object client/CMakeFiles/mysql.dir/mysql.cc.o
[ 88%] Building CXX object client/CMakeFiles/mysql.dir/readline.cc.o
[ 88%] Building CXX object client/CMakeFiles/mysql.dir/__/sql/sql_string.cc.o
make[2]: *** No rule to make target '/nix/store/a13gd3pv849zwsdyn2abgjldnxsx63p1-ncurses-5.9/lib/libcurses.so', needed by 'client/mysql'.  Stop.
CMakeFiles/Makefile2:6795: recipe for target 'client/CMakeFiles/mysql.dir/all' failed
make[1]: *** [client/CMakeFiles/mysql.dir/all] Error 2
Makefile:146: recipe for target 'all' failed
make: *** [all] Error 2
```

Which in fact does not exist (it's a symlink to a nonexistent file).

```
$ ls -l /nix/store/a13gd3pv849zwsdyn2abgjldnxsx63p1-ncurses-5.9/lib/

libcurses.so -> libncursesw.so
libcursesw.so -> libncursesw.so
```
