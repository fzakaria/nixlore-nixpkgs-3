From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: On Darwin, Haskell packages that use hsc2hs cannot be built with GHCJS due to missing libiconv
Date: Wed, 10 May 2017 02:49:28 +0000
Message-ID: <25665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25665
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When attempting to build a package that uses hsc2hs on Darwin, it fails with `ld: library not found for -liconv`.  These packages do work on linux, and I believe they ought to work, despite the concept of using hsc2hs with GHCJS being somewhat strange.

### Steps to reproduce

`nix-build '<nixpkgs>' --argstr system x86_64-darwin -A haskell.packages.ghcjs.clock --keep-going`

Produces output:
```
these derivations will be built:
  /nix/store/1lqcvz5yc2gsdidvsvaswybclqw8xx3a-clock-0.7.2.drv
building ‘/nix/store/1lqcvz5yc2gsdidvsvaswybclqw8xx3a-clock-0.7.2.drv’ on ‘ryan@machost.1365.webhop.org’
building path(s) ‘/nix/store/v2wbvzl7m3dw4661k20q0vj2ca5nag8d-clock-0.7.2’
setupCompilerEnvironmentPhase
Build with /nix/store/r2p99kc5dr1xsc973y8j2ngpgmqm76xk-ghcjs-0.2.0.
unpacking sources
unpacking source archive /nix/store/hmxxy07nmrjqfd6nr0mx8cfj5adxmyb9-clock-0.7.2.tar.gz
source root is clock-0.7.2
setting SOURCE_DATE_EPOCH to timestamp 1461114885 of file clock-0.7.2/tests/test.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/tmp/nix-build-clock-0.7.2.drv-0/package.conf.d -build-runner -j4
[1 of 1] Compiling Main             ( Setup.hs, /private/tmp/nix-build-clock-0.7.2.drv-0/Main.js_o )
Linking Setup.jsexe (Main)
configuring
configureFlags: --verbose --prefix=/nix/store/v2wbvzl7m3dw4661k20q0vj2ca5nag8d-clock-0.7.2 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=clang --package-db=/private/tmp/nix-build-clock-0.7.2.drv-0/package.conf.d --ghc-option=-optl=-Wl,-headerpad_max_install_names --disable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests --ghcjs --extra-lib-dirs=/nix/store/v088pwrxb1s5f3qli6z4yd36y9jp12li-ghc-7.10.3/lib
Configuring clock-0.7.2...
Flags chosen: llvm=False
Dependency base >=2 && <=5: using base-4.8.0.0
Using Cabal-1.22.8.0 compiled by ghc-7.10
Using compiler: ghcjs-0.2.0
Using install prefix: /nix/store/v2wbvzl7m3dw4661k20q0vj2ca5nag8d-clock-0.7.2
Binaries installed in:
/nix/store/v2wbvzl7m3dw4661k20q0vj2ca5nag8d-clock-0.7.2/bin
Libraries installed in:
/nix/store/v2wbvzl7m3dw4661k20q0vj2ca5nag8d-clock-0.7.2/lib/ghcjs-0.2.0/clock-0.7.2
Private binaries installed in:
/nix/store/v2wbvzl7m3dw4661k20q0vj2ca5nag8d-clock-0.7.2/libexec
Data files installed in:
/nix/store/v2wbvzl7m3dw4661k20q0vj2ca5nag8d-clock-0.7.2/share/x86_64-osx-ghcjs-0.2.0-ghc7_10_3/clock-0.7.2
Documentation installed in:
/nix/store/v2wbvzl7m3dw4661k20q0vj2ca5nag8d-clock-0.7.2/share/doc/x86_64-osx-ghcjs-0.2.0-ghc7_10_3/clock-0.7.2
Configuration files installed in:
/nix/store/v2wbvzl7m3dw4661k20q0vj2ca5nag8d-clock-0.7.2/etc
No alex found
Using ar found on system at:
/nix/store/sb6b744nr1abknw0xsk0npscpkvdln9m-cctools-binutils-darwin/bin/ar
No c2hs found
No cpphs found
Using gcc version 4.2.1 given by user at:
/nix/store/kqp0x1ha3zycd9f99613q8sb89anjv7z-clang-wrapper-4.0.0/bin/clang
Using ghc version 7.10.3 found on system at:
/nix/store/v088pwrxb1s5f3qli6z4yd36y9jp12li-ghc-7.10.3/bin/ghc
Using ghc-pkg version 7.10.3 found on system at:
/nix/store/v088pwrxb1s5f3qli6z4yd36y9jp12li-ghc-7.10.3/bin/ghc-pkg
Using ghcjs version 0.2.0 found on system at:
/nix/store/f7azp899hxl8if2h8gqd2dbglfl37hlw-ghcjs-0.2.0-with-packages/bin/ghcjs
Using ghcjs-pkg version 7.10.3 found on system at:
/nix/store/f7azp899hxl8if2h8gqd2dbglfl37hlw-ghcjs-0.2.0-with-packages/bin/ghcjs-pkg
No greencard found
Using haddock version 2.16.1 found on system at:
/nix/store/f7azp899hxl8if2h8gqd2dbglfl37hlw-ghcjs-0.2.0-with-packages/bin/haddock-ghcjs
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/v088pwrxb1s5f3qli6z4yd36y9jp12li-ghc-7.10.3/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/f7azp899hxl8if2h8gqd2dbglfl37hlw-ghcjs-0.2.0-with-packages/bin/hsc2hs-ghcjs
Using hscolour version 1.24 found on system at:
/nix/store/sb1dlrysk9z07df1p4xq9qdqyk5hssgd-hscolour-1.24.1/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/kqp0x1ha3zycd9f99613q8sb89anjv7z-clang-wrapper-4.0.0/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip found on system at:
/nix/store/sb6b744nr1abknw0xsk0npscpkvdln9m-cctools-binutils-darwin/bin/strip
Using tar found on system at:
/nix/store/l4d60hcav2l2sy0ni14g8sg5mh4h2h3n-gnutar-1.29/bin/tar
No uhc found
building
Building clock-0.7.2...
Preprocessing library clock-0.7.2...
ld: library not found for -liconv
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
linking dist/build/System/Clock_hsc_make.o failed (exit code 1)
command was: /nix/store/kqp0x1ha3zycd9f99613q8sb89anjv7z-clang-wrapper-4.0.0/bin/clang dist/build/System/Clock_hsc_make.o dist/build/System/Clock_hsc_utils.o -o dist/build/System/Clock_hsc_make -m64 -L/nix/store/v088pwrxb1s5f3qli6z4yd36y9jp12li-ghc-7.10.3/lib -L/nix/store/r2p99kc5dr1xsc973y8j2ngpgmqm76xk-ghcjs-0.2.0/lib/ghcjs-0.2.0/base-4.8.0.0 -L/nix/store/r2p99kc5dr1xsc973y8j2ngpgmqm76xk-ghcjs-0.2.0/lib/ghcjs-0.2.0/x86_64-osx-ghcjs-0.2.0-ghc7_10_3 -liconv -L/nix/store/r2p99kc5dr1xsc973y8j2ngpgmqm76xk-ghcjs-0.2.0/lib/ghcjs-0.2.0/integer-gmp-0.5.1.0 -L/nix/store/r2p99kc5dr1xsc973y8j2ngpgmqm76xk-ghcjs-0.2.0/lib/ghcjs-0.2.0/x86_64-osx-ghcjs-0.2.0-ghc7_10_3 -L/nix/store/1w6zb68kby979xz6cfcidvjlfz4vpj9j-gmp-6.1.2/lib -lgmp -L/nix/store/r2p99kc5dr1xsc973y8j2ngpgmqm76xk-ghcjs-0.2.0/lib/ghcjs-0.2.0/ghc-prim-0.4.0.0 -L/nix/store/r2p99kc5dr1xsc973y8j2ngpgmqm76xk-ghcjs-0.2.0/lib/ghcjs-0.2.0/rts -lm -ldl
builder for ‘/nix/store/1lqcvz5yc2gsdidvsvaswybclqw8xx3a-clock-0.7.2.drv’ failed with exit code 1
```
## Technical details

* System: OS X 10.11.6 (15G1217)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 9c90ff7e7df9ceadc7335bb43cc67ba92e171d53
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25665
