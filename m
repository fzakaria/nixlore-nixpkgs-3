From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 6.10.1 -> 6.11
Date: Fri, 10 Nov 2017 20:15:08 +0000
Message-ID: <31017.c343574769@nixpkgs.nixlore.dev>
In-Reply-To: <31017@nixpkgs.nixlore.dev>
References: <31017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31017#issuecomment-343574769
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Racket build is failing for me. Any ideas?
@disassembler 
```
libtool: compile:  gcc -g -O2 -Wall -I./.. -I../../../racket/gc2/../include -I../../../racket/gc2/../../rktio -I../../rktio -pthread -DUSE_SENORA_GC -DMZ_USES_SHARED_LIB -c xsrc/numarith.c  -fPIC -DPIC -o .libs/numarith.o
env XFORM_USE_PRECOMP=xsrc/precomp.h ../racketcgc  -cqu ../../../racket/gc2/xform.rkt --setup . --depends --cpp "gcc -E -I./.. -I../../../racket/gc2/../include -I../../../racket/gc2/../../rktio -I../../rktio -pthread   -DUSE_SENORA_GC   -DMZ_USES_SHARED_LIB "  --keep-lines -o xsrc/number.c ../../../racket/gc2/../src/number.c
Error [GCING] 1958 in ../../../racket/gc2/../src/number.c: Function double_is_integer declared __xform_nongcing__, but includes a function call at __isinff128.
Error [GCING] 4050 in ../../../racket/gc2/../src/number.c: Function double_fits_fixnum declared __xform_nongcing__, but includes a function call at __isinff128.
xform: Errors converting
  context...:
   /tmp/nix-build-racket-6.11.drv-0/racket-6.11/src/build/racket/gc2/xform-collects/compiler/private...:8:2: xform
   /tmp/nix-build-racket-6.11.drv-0/racket-6.11/src/build/racket/gc2/xform-collects/xform/xform-mod.rkt: [running body]
   /tmp/nix-build-racket-6.11.drv-0/racket-6.11/src/racket/gc2/xform.rkt: [running body]
make[4]: *** [Makefile:268: xsrc/number.c] Error 1
make[4]: Leaving directory '/tmp/nix-build-racket-6.11.drv-0/racket-6.11/src/build/racket/gc2'
make[3]: *** [Makefile:176: all] Error 2
make[3]: Leaving directory '/tmp/nix-build-racket-6.11.drv-0/racket-6.11/src/build/racket/gc2'
make[2]: *** [Makefile:104: 3m] Error 2
make[2]: Leaving directory '/tmp/nix-build-racket-6.11.drv-0/racket-6.11/src/build/racket'
make[1]: *** [Makefile:58: 3m] Error 2
make[1]: Leaving directory '/tmp/nix-build-racket-6.11.drv-0/racket-6.11/src/build'
make: *** [Makefile:51: all] Error 2
builder for ‘/nix/store/jg5qlq1rr8rds0821yzw7w5bi7xn69a6-racket-6.11.drv’ failed with exit code 2
```
