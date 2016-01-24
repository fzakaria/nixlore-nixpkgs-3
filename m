From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closure-size: fails to build ghc801 (ncurses missing?)
Date: Sun, 24 Jan 2016 00:32:27 +0000
Message-ID: <12582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12582
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context:  very recent `closure-size`, with recent-ish `master` and `staging` merged.

```
[deepfire@andromedae:~/src/moodel]$ nsr /nix/store/c9pkgf4xi4374pgccl00r8cbc0q01lgk-ghc-8.0.0.20160111.drv
these derivations will be built:
  /nix/store/c9pkgf4xi4374pgccl00r8cbc0q01lgk-ghc-8.0.0.20160111.drv
building path(s) ‘/nix/store/mvlpw0ckyp976m7xg19f4kw58svykyiy-ghc-8.0.0.20160111’
unpacking sources
unpacking source archive /nix/store/i1jq96w53crcdc743f6xv7cq8wijbxjd-ghc-8.0.0.20160111-src.tar.xz
source root is ghc-8.0.0.20160111
setting SOURCE_DATE_EPOCH to timestamp 1452505861 of file ghc-8.0.0.20160111/utils/hpc/HpcParser.hs
patching sources
applying patch /nix/store/6bs3wg5my247ilp5xlsahfl6jxis21ai-dont-pass-linker-flags-via-response-files.patch
patching file compiler/main/SysTools.hs
Hunk #2 succeeded at 935 (offset 7 lines).
configuring
configure flags: --prefix=/nix/store/mvlpw0ckyp976m7xg19f4kw58svykyiy-ghc-8.0.0.20160111 --with-gcc=/nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3/bin/cc --with-gmp-includes=/nix/store/w5i7l6yffjxbczc7bk15hd206maf64yx-gmp-6.1.0-dev/include --with-gmp-libraries=/nix/store/w5i7l6yffjxbczc7bk15hd206maf64yx-gmp-6.1.0-dev/lib --with-curses-includes=/nix/store/l40xr9i33pjazdzi96r9zzpz7fbii22d-ncurses-5.9-dev/include --with-curses-libraries=/nix/store/l40xr9i33pjazdzi96r9zzpz7fbii22d-ncurses-5.9-dev/lib 
checking for gfind... no
checking for find... /nix/store/8yz3hf140gymrrymc3ykq3kfr5n40bkj-findutils-4.4.2/bin/find
checking for sort... /nix/store/p723zi0kxs88j11v6s1xd0r2yxs820ia-coreutils-8.24/bin/sort
checking for GHC version date... given 8.0.0.20160111
checking for GHC Git commit id... given 497454fc6610d67a2b2cd7902390c6497bddb483
checking for ghc... /nix/store/hhdqgh1mmrb3jmi62pzlhkyixm06a5sq-ghc-7.10.3/bin/ghc
checking version of ghc... 7.10.3
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking target system type... x86_64-unknown-linux-gnu
Build platform inferred as: x86_64-unknown-linux
Host platform inferred as: x86_64-unknown-linux
Target platform inferred as: x86_64-unknown-linux
GHC build  : x86_64-unknown-linux
GHC host   : x86_64-unknown-linux
GHC target : x86_64-unknown-linux
configure: Building in-tree ghc-pwd
checking for path to top of build tree... /tmp/nix-build-ghc-8.0.0.20160111.drv-0/ghc-8.0.0.20160111
configure: Not cross-compiling, so --with-gcc also sets CC_STAGE0
checking for gcc... /nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3/bin/cc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether /nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3/bin/cc accepts -g... yes
checking for /nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3/bin/cc option to accept ISO C89... none needed
checking how to run the C preprocessor... /nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3/bin/cc -E
checking for grep that handles long lines and -e... /nix/store/sxr5wv9l0kbsyirz38im41wzjcy91bq1-gnugrep-2.22/bin/grep
checking for egrep... /nix/store/sxr5wv9l0kbsyirz38im41wzjcy91bq1-gnugrep-2.22/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking minix/config.h usability... no
checking minix/config.h presence... no
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking how to run the C preprocessor... /nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3/bin/cc -E
checking for ld... /nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3/bin/ld
checking for nm... /nix/store/x8fly6pj2z1703bln9c1ylhqd4wlfs37-binutils-2.23.1-dev/bin/nm
checking for objdump... /nix/store/x8fly6pj2z1703bln9c1ylhqd4wlfs37-binutils-2.23.1-dev/bin/objdump
checking for ar... /nix/store/x8fly6pj2z1703bln9c1ylhqd4wlfs37-binutils-2.23.1-dev/bin/ar
checking for ranlib... /nix/store/x8fly6pj2z1703bln9c1ylhqd4wlfs37-binutils-2.23.1-dev/bin/ranlib
checking for llc-3.7... no
checking for llc... no
checking for opt-3.7... no
checking for opt... no
checking for llc... no
checking for opt... no
checking whether #! works in shell scripts... yes
checking for perl... /nix/store/kkkkpn69jjmll8xhrwpbwd292rgai03q-perl-5.20.3/bin/perl
checking version of gcc... 4.9.3
checking whether C compiler is clang... no
checking whether C compiler has an LLVM back end... no
checking whether ld is GNU ld... yes
checking whether ld understands --build-id... yes
checking whether ld understands -no_compact_unwind... yes
checking whether ld understands -filelist... no
....
"inplace/bin/ghc-cabal" configure libraries/terminfo dist-boot "" --with-ghc="/nix/store/hhdqgh1mmrb3jmi62pzlhkyixm06a5sq-ghc-7.10.3/bin/ghc" --with-ghc-pkg="/nix/store/hhdqgh1mmrb3jmi62pzlhkyixm06a5sq-ghc-7.10.3/bin/ghc-pkg"  --package-db=/tmp/nix-build-ghc-8.0.0.20160111.drv-0/ghc-8.0.0.20160111/libraries/bootstrapping.conf --disable-library-for-ghci --enable-library-vanilla --disable-library-profiling --disable-shared --with-hscolour="/nix/store/3j5hmkqs975d336xwsdjq8znzzzpgpf4-hscolour-1.23/bin/HsColour" --configure-option=CFLAGS="-Wall -fno-stack-protector    -Werror=unused-but-set-variable -Wno-error=inline" --configure-option=LDFLAGS="  " --configure-option=CPPFLAGS="   " --gcc-options="-Wall -fno-stack-protector    -Werror=unused-but-set-variable -Wno-error=inline   " --configure-option=--with-gmp-includes="/nix/store/w5i7l6yffjxbczc7bk15hd206maf64yx-gmp-6.1.0-dev/include" --configure-option=--with-gmp-libraries="/nix/store/w5i7l6yffjxbczc7bk15hd206maf64yx-gmp-6.1.0-dev/lib" --configure-option=--with-curses-includes="/nix/store/l40xr9i33pjazdzi96r9zzpz7fbii22d-ncurses-5.9-dev/include" --configure-option=--with-curses-libraries="/nix/store/l40xr9i33pjazdzi96r9zzpz7fbii22d-ncurses-5.9-dev/lib"   --constraint "binary == 0.8.0.0"   --constraint "Cabal == 1.23.0.0"   --constraint "hpc == 0.6.0.3"   --constraint "ghc-boot == 8.0.0.20160111"   --constraint "hoopl == 3.10.2.1"   --constraint "transformers == 0.5.0.0"   --constraint "template-haskell == 2.11.0.0"   --constraint "terminfo == 0.4.0.2" --with-gcc="/nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3/bin/cc" --with-ar="/nix/store/x8fly6pj2z1703bln9c1ylhqd4wlfs37-binutils-2.23.1-dev/bin/ar"  
Configuring terminfo-0.4.0.2...
configure: WARNING: unrecognized options: --with-compiler, --with-gmp-includes, --with-gmp-libraries
checking for gcc... /nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3/bin/cc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether /nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3/bin/cc accepts -g... yes
checking for /nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3/bin/cc option to accept ISO C89... none needed
checking how to run the C preprocessor... /nix/store/56zbw0cks8wj4ygivc4q9vy842jzw4cp-gcc-wrapper-4.9.3/bin/cc -E
checking for grep that handles long lines and -e... /nix/store/sxr5wv9l0kbsyirz38im41wzjcy91bq1-gnugrep-2.22/bin/grep
checking for egrep... /nix/store/sxr5wv9l0kbsyirz38im41wzjcy91bq1-gnugrep-2.22/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking ncurses.h usability... yes
checking ncurses.h presence... yes
checking for ncurses.h... yes
checking for setupterm in -ltinfo... no
checking for setupterm in -lncursesw... no
checking for setupterm in -lncurses... no
checking for setupterm in -lcurses... no
configure: error: in `/tmp/nix-build-ghc-8.0.0.20160111.drv-0/ghc-8.0.0.20160111/libraries/terminfo':
configure: error: curses library not found, so this package cannot be built
See `config.log' for more details
libraries/terminfo/ghc.mk:3: recipe for target 'libraries/terminfo/dist-boot/package-data.mk' failed
make[1]: *** [libraries/terminfo/dist-boot/package-data.mk] Error 1
Makefile:122: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/c9pkgf4xi4374pgccl00r8cbc0q01lgk-ghc-8.0.0.20160111.drv’ failed with exit code 2
error: build of ‘/nix/store/c9pkgf4xi4374pgccl00r8cbc0q01lgk-ghc-8.0.0.20160111.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12582
