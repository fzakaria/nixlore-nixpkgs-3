From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7.8 build fails on OSX Yosemite
Date: Mon, 17 Nov 2014 16:39:15 +0000
Message-ID: <4934.c63333094@nixpkgs.nixlore.dev>
In-Reply-To: <4934@nixpkgs.nixlore.dev>
References: <4934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4934#issuecomment-63333094
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @aflatter! That's progress, but now I get this:
```
building /nix/store/wiyxi6fyag4s4fca8qdi75zh5lxzh6ip-zlib-1.2.8
unpacking sources
unpacking source archive /nix/store/a048k7r603jq7sphp907zja27gpyzbx1-zlib-1.2.8.tar.gz
source root is zlib-1.2.8
patching sources
configuring
configure flags: --prefix=/nix/store/wiyxi6fyag4s4fca8qdi75zh5lxzh6ip-zlib-1.2.8 --shared 
Checking for shared library support...
Building shared library libz.1.2.8.dylib with /nix/store/5fr5lnkb8dg9dzc1m6z16pnpjivgcddf-clang-wrapper-9.9.9/bin/clang.
Checking for off64_t... No.
Checking for fseeko... No.
Checking for strerror... No.
Checking for unistd.h... No.
Checking for stdarg.h... Yes.
Checking whether to use vs[n]printf() or s[n]printf()... using s[n]printf().
Checking for snprintf() in stdio.h... No.
  WARNING: snprintf() not found, falling back to sprintf(). zlib
  can build but will be open to possible buffer-overflow security
  vulnerabilities.
Checking for return value of sprintf()... No.
  WARNING: apparently sprintf() does not return a value. zlib
  can build but will be open to possible string-format security
  vulnerabilities.
Checking for attribute(visibility) support... Yes.
building
make flags: SHELL=/bin/bash    
/nix/store/5fr5lnkb8dg9dzc1m6z16pnpjivgcddf-clang-wrapper-9.9.9/bin/clang -O3  -DNO_FSEEKO -DNO_STRERROR -DNO_snprintf -DHAS_sprintf_void -DHAVE_HIDDEN -I. -c -o example.o test/example.c
In file included from test/example.c:8:
In file included from ./zlib.h:34:
./zconf.h:421:14: fatal error: 'sys/types.h' file not found
#    include <sys/types.h>      /* for off_t */
             ^
1 error generated.
make: *** [example.o] Error 1
```
This is after **not** building several derivations that a --dry-run says will be, including LLVM 3.5.0, etc. So again, it looks (to me, naïvely) like something is using the system toolchain when it shouldn't be: it should be building LLVM/clang, then using the built clang to build anything in C/C++.

Any further thoughts?

Thanks again for the help!
