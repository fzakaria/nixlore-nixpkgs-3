From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on Sierra
Date: Wed, 12 Oct 2016 15:50:14 +0000
Message-ID: <19470.c253253629@nixpkgs.nixlore.dev>
In-Reply-To: <19470@nixpkgs.nixlore.dev>
References: <19470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19470#issuecomment-253253629
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me on `guile`, looks `libiconv`-related:
```
building path(s) ‘/nix/store/npls5igazx2klzlhiahga8sabjhwgpy9-guile-2.0.12’
unpacking sources
unpacking source archive /nix/store/6wxv9ql92dacm2hrgx7jzw0yqkvn8j4q-guile-2.0.12.tar.xz
source root is guile-2.0.12
setting SOURCE_DATE_EPOCH to timestamp 1468511131 of file guile-2.0.12/ChangeLog
patching sources
applying patch /nix/store/xjgpk6l966iq6667bw666pmvmzvxsbpz-disable-gc-sensitive-tests.patch
patching file test-suite/tests/gc.test
Hunk #1 succeeded at 70 with fuzz 2 (offset 3 lines).
patching file test-suite/tests/threads.test
Hunk #1 succeeded at 415 (offset 49 lines).
applying patch /nix/store/hfr9x8ifhh5pyfw5gbzwiahgglc3pk40-eai_system.patch
patching file test-suite/tests/net-db.test
applying patch /nix/store/vxrlz56mnfg2g40ihczbjvm2xnzbddbw-clang.patch
patching file lib/stdint.in.h
Hunk #1 succeeded at 73 (offset -1 lines).
configuring
fixing libtool script ./build-aux/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/npls5igazx2klzlhiahga8sabjhwgpy9-guile-2.0.12 --with-libreadline-prefix 
checking for a BSD-compatible install... /nix/store/ljglli49nay33shrz2pkq89qvgbvjdx2-coreutils-8.25/bin/install -c
...
make[2]: Entering directory '/private/var/folders/yz/8pcqf42123vg6dqqq145w15c0000gn/T/nix-build-guile-2.0.12.drv-0/guile-2.0.12/libguile'
  GEN      libpath.h
  GEN      vm-i-system.i
  GEN      vm-i-scheme.i
  GEN      vm-i-loader.i
  SNARF  alist.x
  SNARF  arbiters.x
  SNARF  array-handle.x
  SNARF  array-map.x
  SNARF  arrays.x
  SNARF  async.x
  SNARF  backtrace.x
  SNARF  boolean.x
  SNARF  bitvectors.x
  SNARF  bytevectors.x
  SNARF  chars.x
  SNARF  control.x
  SNARF  continuations.x
  SNARF  debug.x
  SNARF  deprecated.x
  SNARF  deprecation.x
  SNARF  dynl.x
  SNARF  dynwind.x
  SNARF  eq.x
  SNARF  error.x
  SNARF  eval.x
  SNARF  evalext.x
  SNARF  expand.x
  SNARF  extensions.x
  SNARF  feature.x
  SNARF  filesys.x
  SNARF  fluids.x
  SNARF  foreign.x
  SNARF  fports.x
  SNARF  gc-malloc.x
  SNARF  gc.x
  SNARF  gettext.x
  SNARF  generalized-arrays.x
  SNARF  generalized-vectors.x
  SNARF  goops.x
  SNARF  gsubr.x
  SNARF  guardians.x
  SNARF  hash.x
  SNARF  hashtab.x
  SNARF  hooks.x
  SNARF  i18n.x
  SNARF  init.x
  SNARF  ioext.x
  SNARF  keywords.x
  SNARF  list.x
  SNARF  load.x
  SNARF  macros.x
  SNARF  mallocs.x
  SNARF  memoize.x
  SNARF  modules.x
  SNARF  numbers.x
  SNARF  objprop.x
  SNARF  options.x
  SNARF  pairs.x
  SNARF  ports.x
ports.c:35:10: fatal error: 'iconv.h' file not found
#include <iconv.h>
         ^
1 error generated.
make[2]: *** [Makefile:3740: ports.x] Error 1
make[2]: Leaving directory '/private/var/folders/yz/8pcqf42123vg6dqqq145w15c0000gn/T/nix-build-guile-2.0.12.drv-0/guile-2.0.12/libguile'
make[1]: *** [Makefile:1838: all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/yz/8pcqf42123vg6dqqq145w15c0000gn/T/nix-build-guile-2.0.12.drv-0/guile-2.0.12'
make: *** [Makefile:1724: all] Error 2
builder for ‘/nix/store/hryxpgd5n62pr4wglp1rci0n8lfc5i0w-guile-2.0.12.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/84a5i3dnkaz9hm0zf69h85lq2755dhk4-autogen-5.18.7.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/w5xa5q8lnnrqfz117yfcaqi3yx79fc4p-scheme48-1.9.2’
cannot build derivation ‘/nix/store/l714yy397k45gy8amisb19wjiihb024g-gnutls-3.4.15.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/p528ngfbr37g2x761364y6sfqbb48wpd-gnupg-2.1.15.drv’: 1 dependencies couldn't be built
killing process 71303
building path(s) ‘/nix/store/g83x18skwcqrbxspl6x58apd946zp0x0-sharutils-4.11.1’
cannot build derivation ‘/nix/store/hgc85njy1h0wmhdiy19a6w2hbrgcdqlf-shell-env.drv’: 1 dependencies couldn't be built
killing process 71305
cannot build derivation ‘/nix/store/cbfwdcd7r3dza4mfhikchqmc6v2hyivq-meta-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/cbfwdcd7r3dza4mfhikchqmc6v2hyivq-meta-env.drv’ failed
```
(Note that I merged this PR with `master` at da36847d925058fd86f027b64cc712c57be11ad8.)
