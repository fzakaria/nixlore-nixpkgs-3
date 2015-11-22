From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: libdevil: build fails on darwin, because of gcc specific flag
Date: Sun, 22 Nov 2015 19:23:46 +0000
Message-ID: <11207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11207
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
libtool: compile:  clang++ -DHAVE_CONFIG_H -I. -I../include/IL -I ./../src-IL/include -I ./../include -fgnu89-inline -msse -msse2 -msse3 -D_THREAD_SAFE -I/nix/store/z88jfdirmcfwlbig8rdhl39jaji828fi-openexr-2.2.0/include/OpenEXR -I/nix/store/fnm2irdhsw15hfqd9ldvjc90vn3qbnn9-ilmbase-2.2.0/include/OpenEXR -O3 -c ./../src-IL/src/il_exr.cpp  -fno-common -DPIC -o .libs/libIL_la-il_exr.o
error: invalid argument '-fgnu89-inline' not allowed with 'C++/ObjC++'
Makefile:1365: recipe for target 'libIL_la-il_exr.lo' failed
make[1]: *** [libIL_la-il_exr.lo] Error 1
make[1]: Leaving directory '/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-libdevil-1.7.8.drv-0/devil-1.7.8/lib'
Makefile:322: recipe for target 'all-recursive' failed
make: *** [all-recursive] Error 1
builder for ‘/nix/store/8rmcqcbwghy199qz0qh1yyp4gx0jja2v-libdevil-1.7.8.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/xgpqac16nipcjnrkkarf2cyqz3wp6rzn-graphviz-2.38.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/xgpqac16nipcjnrkkarf2cyqz3wp6rzn-graphviz-2.38.0.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11207
