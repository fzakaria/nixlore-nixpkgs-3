From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "sassc" fails to build on pure-darwin: `ld: library not found for -lstdc++`
Date: Sun, 25 Oct 2015 07:55:23 +0000
Message-ID: <10595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10595
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

sassc doesn't compile with pure-darwin.

Steps to reproduce, using nixpkgs `5c34563`:
- uname -a
  
  ```
  Darwin Utkus-MacBook-Pro.local 14.5.0 Darwin Kernel Version 14.5.0: Tue Sep  1 21:23:09 PDT 2015; root:xnu-2782.50.1~1/RELEASE_X86_64 x86_64
  ```
- nix-shell --pure -p sassc
  
  ```
  make all-am
  make[1]: Entering directory '/private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-sassc-3.2.4.drv-0/sassc-3.2.4'
  clang -DHAVE_CONFIG_H -I. -Wall -fPIC -DSASSC_VERSION="\"3.2.4\"" -O2 -I/usr/include -g -O2 -c -o sassc-sassc.o test -f 'sassc.c' || echo './'sassc.c
  /nix/store/lqk1zn0p3b58x5fib175zi9nmz18r5g3-bash-4.3-p42/bin/bash ./libtool --tag=CC --mode=link clang -Wall -fPIC -DSASSC_VERSION="\"3.2.4\"" -O2 -I/usr/include -g -O2 -std=c++0x -ldl -lsass -lstdc++ -lm -o sassc sassc-sassc.o
  libtool: link: clang -Wall -fPIC -DSASSC_VERSION=\"3.2.4\" -O2 -I/usr/include -g -O2 -std=c++0x -o sassc sassc-sassc.o -ldl -lsass -lstdc++ -lm
  ld: library not found for -lstdc++
  clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
  Makefile:451: recipe for target 'sassc' failed
  make[1]: *** [sassc] Error 1
  make[1]: Leaving directory '/private/var/folders/3l/qs29hjmn4pzgvltcrmm0rkp40000gn/T/nix-build-sassc-3.2.4.drv-0/sassc-3.2.4'
  Makefile:348: recipe for target 'all' failed
  make: *** [all] Error 2
  builder for ‘/nix/store/yq098rhb0rc8qamglia30ja9jy2l0siy-sassc-3.2.4.drv’ failed with exit code 2
  error: build of ‘/nix/store/yq098rhb0rc8qamglia30ja9jy2l0siy-sassc-3.2.4.drv’ failed
  ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10595
