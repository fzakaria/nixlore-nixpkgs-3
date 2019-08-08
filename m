From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Thu, 08 Aug 2019 11:25:07 +0000
Message-ID: <65222.rc311984488@nixpkgs.nixlore.dev>
In-Reply-To: <65222.rc311812387@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.rc311812387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r311984488
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3758,7 +3758,7 @@ in {
>  
>    monotonic = callPackage ../development/python-modules/monotonic { };
>  
> -  MySQL_python = callPackage ../development/python-modules/mysql_python { };
> +  MySQL_python = callPackage ../development/python-modules/mysql_python { libmysql = pkgs.mariadb-connector-c_2_3; };

With mariadb connector-c v3.1 error build
```
builder for '/nix/store/8sfw1ql6ia1wznyshylk6j69d2wyq2h7-python2.7-MySQL-python-1.2.5.drv' failed with exit code 1; last 10 log lines:
  copying MySQLdb/constants/CLIENT.py -> build/lib.linux-x86_64-2.7/MySQLdb/constants
  running build_ext
  building '_mysql' extension
  creating build/temp.linux-x86_64-2.7
  gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -Dversion_info=(1,2,5,'final',1) -D__version__=1.2.5 -I/nix/store/h258lj4fc791l0lzdz04bf9za715fvxz-mariadb-connector-c-3.1.2/include/mariadb -I/nix/store/h258lj4fc791l0lzdz04bf9za715fvxz-mariadb-connector-c-3.1.2/include/mariadb/mysql -I/nix/store/whb8vd9pmssdmzhqffzkc3vz6ih3q1yk-python-2.7.16/include/python2.7 -c _mysql.c -o build/temp.linux-x86_64-2.7/_mysql.o
  _mysql.c:44:10: fatal error: my_config.h: No such file or directory
   #include "my_config.h"
            ^~~~~~~~~~~~~
  compilation terminated.
  error: command 'gcc' failed with exit status 1
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/8sfw1ql6ia1wznyshylk6j69d2wyq2h7-python2.7-MySQL-python-1.2.5.drv' failed
```
