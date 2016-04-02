From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype crashes when using qt4 built with gcc5.3. qt4-xml-patterns needs to be factored out. (was: Skype crash when starting in 16.03-beta)
Date: Sat, 02 Apr 2016 16:44:30 +0000
Message-ID: <14234.c204756097@nixpkgs.nixlore.dev>
In-Reply-To: <14234@nixpkgs.nixlore.dev>
References: <14234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14234#issuecomment-204756097
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build for me on 16.03 due to mysql:

```
make: *** [ibase.o] Error 1
InterBase disabled.
MySQL (thread-safe) auto-detection... ()
clang++ -c -pipe -O2 -Wall -W  -I../../../mkspecs/linux-g++ -I. -I/nix/store/nz04l5bz5db1mgm73z09i0xb12hrphrf-mariadb-10.1.9-lib/include/mysql -I/nix/store/nz04l5bz5db1mgm73z09i0xb12hrphrf-mariadb-10.1.9-lib/include -o mysql.o ../mysql/mysql.cpp
clang++ -Wl,-O1 -o mysql_r mysql.o     -L/nix/store/nz04l5bz5db1mgm73z09i0xb12hrphrf-mariadb-10.1.9-lib/lib -lmysqlclient -lpthread -L/nix/store/2n5gfvw68ln8llzr4did7ily940jyn4p-zlib-1.2.8/lib -lz -lm -ldl -L/nix/store/nqv2a1g42fshp27mhxxv8pfa7j06pjms-o
penssl-1.0.2g/lib -lssl -lcrypto -lmysqlclient_r 
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: skipping incompatible /nix/store/nz04l5bz5db1mgm73z09i0xb12hrphrf-mariadb-10.1.9-lib/lib/libmysqlclient.so when searching for -lmysqlclient
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: skipping incompatible /nix/store/nz04l5bz5db1mgm73z09i0xb12hrphrf-mariadb-10.1.9-lib/lib/libmysqlclient.so when searching for -lmysqlclient
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: cannot find -lmysqlclient
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: skipping incompatible /nix/store/8jb07ajca86wfrp6ssni8n2fxzmsf2qf-glibc-2.23/lib/libpthread.so when searching for -lpthread
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: skipping incompatible /nix/store/8jb07ajca86wfrp6ssni8n2fxzmsf2qf-glibc-2.23/lib/libpthread.a when searching for -lpthread
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
Makefile:98: recipe for target 'mysql_r' failed
make: *** [mysql_r] Error 1
MySQL (thread-safe) disabled.
MySQL (thread-unsafe) auto-detection... ()
clang++ -c -pipe -O2 -Wall -W  -I../../../mkspecs/linux-g++ -I. -I/nix/store/nz04l5bz5db1mgm73z09i0xb12hrphrf-mariadb-10.1.9-lib/include/mysql -I/nix/store/nz04l5bz5db1mgm73z09i0xb12hrphrf-mariadb-10.1.9-lib/include -o mysql.o mysql.cpp
clang++ -Wl,-O1 -o mysql mysql.o     -L/nix/store/nz04l5bz5db1mgm73z09i0xb12hrphrf-mariadb-10.1.9-lib/lib -lpthread -L/nix/store/2n5gfvw68ln8llzr4did7ily940jyn4p-zlib-1.2.8/lib -lz -lm -ldl -L/nix/store/nqv2a1g42fshp27mhxxv8pfa7j06pjms-openssl-1.0.2g/li
b -lssl -lcrypto -lmysqlclient 
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: skipping incompatible /nix/store/8jb07ajca86wfrp6ssni8n2fxzmsf2qf-glibc-2.23/lib/libpthread.so when searching for -lpthread
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: skipping incompatible /nix/store/8jb07ajca86wfrp6ssni8n2fxzmsf2qf-glibc-2.23/lib/libpthread.a when searching for -lpthread
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: skipping incompatible /nix/store/2n5gfvw68ln8llzr4did7ily940jyn4p-zlib-1.2.8/lib/libz.so when searching for -lz
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: skipping incompatible /nix/store/2n5gfvw68ln8llzr4did7ily940jyn4p-zlib-1.2.8/lib/libz.a when searching for -lz
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: skipping incompatible /nix/store/2n5gfvw68ln8llzr4did7ily940jyn4p-zlib-1.2.8/lib/libz.so when searching for -lz
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: skipping incompatible /nix/store/2n5gfvw68ln8llzr4did7ily940jyn4p-zlib-1.2.8/lib/libz.a when searching for -lz
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: cannot find -lz
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: skipping incompatible /nix/store/8jb07ajca86wfrp6ssni8n2fxzmsf2qf-glibc-2.23/lib/libm.so when searching for -lm
/nix/store/pl1578x6z8vyn2w51lqg7gb58x0n6np5-binutils-2.26/bin/ld: skipping incompatible /nix/store/8jb07ajca86wfrp6ssni8n2fxzmsf2qf-glibc-2.23/lib/libm.a when searching for -lm
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
Makefile:98: recipe for target 'mysql' failed
make: *** [mysql] Error 1
MySQL (thread-unsafe) disabled.
MySQL support cannot be enabled due to functionality tests!
 Turn on verbose messaging (-v) to ./configure to see the final report.
 If you believe this message is in error you may use the continue
 switch (-continue) to ./configure to continue.
```
