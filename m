From: "orphaninstance" <orphaninstance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.gcc fails to build on OS X
Date: Fri, 01 Sep 2017 02:09:05 +0000
Message-ID: <6148.c326468693@nixpkgs.nixlore.dev>
In-Reply-To: <6148@nixpkgs.nixlore.dev>
References: <6148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6148#issuecomment-326468693
X-GitHub-Login: orphaninstance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to dredge this up, but I thought you might want to know it seems to be broken again. Here's the last of my output when I try to install. Let me know if I can provide any more info.
```
$ nix-env -i gcc
[...]
clang -c -DHAVE_CONFIG_H -g   -I. -I../../gcc-5.4.0/libiberty/../include  -W -Wall -Wwrite-strings -Wc++-compat -Wstrict-prototypes -pedantic  ../../gcc-5.4.0/libiberty/fdmatch.c -o fdmatch.o
if [ x"-fno-common" != x ]; then \
  clang -c -DHAVE_CONFIG_H -g   -I. -I../../gcc-5.4.0/libiberty/../include  -W -Wall -Wwrite-strings -Wc++-compat -Wstrict-prototypes -pedantic  -fno-common ../../gcc-5.4.0/libiberty/fibheap.c -o pic/fibheap.o; \
else true; fi
../../gcc-5.4.0/libiberty/fibheap.c:151:7: warning: implicit declaration of function 'free' is invalid in C99 [-Wimplicit-function-declaration]
      free (heapa);
      ^
../../gcc-5.4.0/libiberty/fibheap.c:151:7: warning: this function declaration is not a prototype [-Wstrict-prototypes]
../../gcc-5.4.0/libiberty/fibheap.c:220:30: error: use of undeclared identifier 'LONG_MIN'
  if (okey == key && okey != FIBHEAPKEY_MIN)
                             ^
../../gcc-5.4.0/libiberty/fibheap.c:38:24: note: expanded from macro 'FIBHEAPKEY_MIN'
#define FIBHEAPKEY_MIN  LONG_MIN
                        ^
../../gcc-5.4.0/libiberty/fibheap.c:261:36: error: use of undeclared identifier 'LONG_MIN'
  fibheap_replace_key (heap, node, FIBHEAPKEY_MIN);
                                   ^
../../gcc-5.4.0/libiberty/fibheap.c:38:24: note: expanded from macro 'FIBHEAPKEY_MIN'
#define FIBHEAPKEY_MIN  LONG_MIN
                        ^
../../gcc-5.4.0/libiberty/fibheap.c:265:7: warning: implicitly declaring library function 'abort' with type 'void (void) __attribute__((noreturn))' [-Wimplicit-function-declaration]
      abort ();
      ^
../../gcc-5.4.0/libiberty/fibheap.c:265:7: note: include the header <stdlib.h> or explicitly provide a declaration for 'abort'
../../gcc-5.4.0/libiberty/fibheap.c:368:3: warning: implicitly declaring library function 'memset' with type 'void *(void *, int, unsigned long)' [-Wimplicit-function-declaration]
  memset (a, 0, sizeof (fibnode_t) * D);
  ^
../../gcc-5.4.0/libiberty/fibheap.c:368:3: note: include the header <string.h> or explicitly provide a declaration for 'memset'
4 warnings and 2 errors generated.
make[3]: *** [Makefile:752: fibheap.o] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-gcc-5.4.0.drv-0/build/libiberty'
make[2]: *** [Makefile:9595: all-stage1-libiberty] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-gcc-5.4.0.drv-0/build'
make[1]: *** [Makefile:19039: stage1-bubble] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-gcc-5.4.0.drv-0/build'
make: *** [Makefile:19344: bootstrap] Error 2
builder for ‘/nix/store/67k9dxxarnjmn80x02ix4lcwha73mbq5-gcc-5.4.0.drv’ failed with exit code 2
error: build of ‘/nix/store/67k9dxxarnjmn80x02ix4lcwha73mbq5-gcc-5.4.0.drv’ failed
```
