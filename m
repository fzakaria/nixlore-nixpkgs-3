From: "Calvin-L" <Calvin-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc7 libstdc++ on darwin fails to compile
Date: Sun, 16 Feb 2020 17:25:34 +0000
Message-ID: <73319.c586731157@nixpkgs.nixlore.dev>
In-Reply-To: <73319@nixpkgs.nixlore.dev>
References: <73319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73319#issuecomment-586731157
X-GitHub-Login: Calvin-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi from the distant future, 3 months later. I am experiencing this exact problem. GCC 9 and GFortran 9 also fail to compile with a similar error about `aligned_alloc`.

(Background: I have Nix installed to the nonstandard location `/opt/nix` to work around NixOS/nix#2925, so I have to compile everything from scratch.)

I've done some digging and I think I have a lead on what's causing this (but no solution yet). Having seen what's wrong, it's actually surprising to me that GCC builds on _any_ Darwin computer. We really need to figure out why our systems are different from the Nix build farm.

Here are the relevant snippets, in order from "easiest to obtain" to "hardest to obtain".

GCC 9 failure when compiling libgomp:
```
libtool: compile:  /private/var/folders/d4/n6djsq8x5dv0jfx84hzl0v000000gn/T/nix-build-gfortran-9.2.0.drv-0/build/./gcc/xgcc -B/private/var/folders/d4/n6djsq8x5dv0jfx84hzl0v000000gn/T/nix-build-gfortran-9.2.0.drv-0/build/./gcc/ -O2 -I/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/include -B/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib/ -idirafter /opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/include -Wl,-rpath,/opt/nix/store/i88p6f3dznkc5n9i955m7z94icwp0gcd-gfortran-9.2.0-lib/lib -Wl,-L/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -Wl,-rpath -Wl,/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -Wl,-L/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -fno-checking -DHAVE_CONFIG_H -I. -I../../../gcc-9.2.0/libgomp -I../../../gcc-9.2.0/libgomp/config/bsd -I../../../gcc-9.2.0/libgomp/config/darwin -I../../../gcc-9.2.0/libgomp/config/posix -I../../../gcc-9.2.0/libgomp -I../../../gcc-9.2.0/libgomp/../include -Wall -pthread -Werror -O2 -I/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/include -B/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib/ -idirafter /opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/include -Wl,-rpath,/opt/nix/store/i88p6f3dznkc5n9i955m7z94icwp0gcd-gfortran-9.2.0-lib/lib -Wl,-L/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -Wl,-rpath -Wl,/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -Wl,-L/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -MT alloc.lo -MD -MP -MF .deps/alloc.Tpo -c ../../../gcc-9.2.0/libgomp/alloc.c  -fno-common -DPIC -o .libs/alloc.o
../../../gcc-9.2.0/libgomp/alloc.c: In function 'gomp_aligned_alloc':
../../../gcc-9.2.0/libgomp/alloc.c:69:9: error: implicit declaration of function 'aligned_alloc' [-Werror=implicit-function-declaration]
   69 |   ret = aligned_alloc (al, size);
      |         ^~~~~~~~~~~~~
../../../gcc-9.2.0/libgomp/alloc.c:69:9: error: incompatible implicit declaration of built-in function 'aligned_alloc' [-Werror]
../../../gcc-9.2.0/libgomp/alloc.c:32:1: note: include '<stdlib.h>' or provide a declaration of 'aligned_alloc'
   31 | #include "libgomp.h"
  +++ |+#include <stdlib.h>
   32 | #include <stdlib.h>
cc1: all warnings being treated as errors
make[5]: *** [Makefile:787: alloc.lo] Error 1
make[5]: *** Waiting for unfinished jobs....
```
With GCC 8 I get the same build failure in the original issue description, which is worded differently but is essentially the same.

One of the many messages printed when configuring libgomp:
```
checking for aligned_alloc... yes
```
Aha, now _that's_ suspicious. The `stdlib.h` header in `/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/include/` actually doesn't have `aligned_alloc`!
```
~/Desktop $ fgrep -r aligned_alloc /opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/include/
~/Desktop $
```
How did the configure script find it?

Here's a look at libgomp's `config.log` file:
```
configure:15826: checking for aligned_alloc
configure:15826: /private/var/folders/d4/n6djsq8x5dv0jfx84hzl0v000000gn/T/nix-build-gfortran-9.2.0.drv-0/build/./gcc/xgcc -B/private/var/folders/d4/n6djsq8x5dv0jfx84hzl0v000000gn/T/nix-build-gfortran-9.2.0.drv-0/build/./gcc/ -O2 -I/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/include -B/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib/ -idirafter /opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/include -Wl,-rpath,/opt/nix/store/i88p6f3dznkc5n9i955m7z94icwp0gcd-gfortran-9.2.0-lib/lib -Wl,-L/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -Wl,-rpath -Wl,/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -Wl,-L/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib   -fno-checking -o conftest -O2 -I/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/include -B/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib/ -idirafter /opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/include -Wl,-rpath,/opt/nix/store/i88p6f3dznkc5n9i955m7z94icwp0gcd-gfortran-9.2.0-lib/lib -Wl,-L/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -Wl,-rpath -Wl,/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -Wl,-L/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -pthread  -Wl,-rpath,/opt/nix/store/i88p6f3dznkc5n9i955m7z94icwp0gcd-gfortran-9.2.0-lib/lib -Wl,-L/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -Wl,-rpath -Wl,/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib -Wl,-L/opt/nix/store/37cahk3ls7il678l1a3g015k59rgclf7-Libsystem-osx-10.12.6/lib conftest.c -ldl  >&5
conftest.c:70:6: warning: conflicting types for built-in function 'aligned_alloc'; expected 'void *(long unsigned int,  long unsigned int)' [-Wbuiltin-declaration-mismatch]
   70 | char aligned_alloc ();
      |      ^~~~~~~~~~~~~
conftest.c:58:1: note: 'aligned_alloc' is declared in header '<stdlib.h>'
   57 | # include <limits.h>
   58 | #else
configure:15826: $? = 0
configure:15826: result: yes
```
So, here's my hypothesis:

 - GCC recognizes `aligned_alloc` as a builtin procedure and handles it specially.
 - The bootstrap compiler `xgcc` uses GCC's special handling for `aligned_alloc` but also uses the standard library in `[nix-store]/[hash]-Libsystem-osx-10.12.6`.
 - During configuration, `xgcc` converts what _should_ be an error about missing `aligned_alloc` to a warning about how it has been implicitly declared.
 - During compilation, `xgcc` properly throws an error about missing `aligned_alloc`.
