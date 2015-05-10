From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal-helper fails to test
Date: Sun, 10 May 2015 17:11:38 +0000
Message-ID: <7793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7793
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the latest nixos-unstable (`15.05pre61966.75ebc3c (Dingo)`)
Trying `nix-env -iA nixos.pkgs.haskellngPackages.cabal-helper`
Getting
```
installing ‘haskell-cabal-helper-0.3.4.0’
these derivations will be built:
  /nix/store/v5k6zkzx79ihssdzg4rkk8q23q52xxqx-haskell-cabal-helper-0.3.4.0.drv
building path(s) ‘/nix/store/lav915naiz6iqpsg8ssjqdw29wmwn649-haskell-cabal-helper-0.3.4.0’
setupCompilerEnvironmentPhase
Build with /nix/store/x6vp7154r4m8hc7fhgngakkbg8y8pqnm-ghc-7.10.1.
unpacking sources
unpacking source archive /nix/store/73gdbpc1g9da9k4z1xrwg58zifx5f2cn-cabal-helper-0.3.4.0.tar.gz
source root is cabal-helper-0.3.4.0
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-cabal-helper-0.3.4.0.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-cabal-helper-0.3.4.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/lav915naiz6iqpsg8ssjqdw29wmwn649-haskell-cabal-helper-0.3.4.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-haskell-cabal-helper-0.3.4.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/lav915naiz6iqpsg8ssjqdw29wmwn649-haskell-cabal-helper-0.3.4.0/lib/ghc-7.10.1/cabal-helper-0.3.4.0 --ghc-option=-j1 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring cabal-helper-0.3.4.0...
Dependency Cabal >=1.14 && <1.23: using Cabal-1.22.2.0
Dependency base >=4.5 && <5: using base-4.8.0.0
Dependency bytestring -any: using bytestring-0.10.6.0
Dependency cabal-helper -any: using cabal-helper-0.3.4.0
Dependency data-default -any: using data-default-0.5.3
Dependency directory -any: using directory-1.2.2.0
Dependency filepath -any: using filepath-1.4.0.0
Dependency ghc-prim -any: using ghc-prim-0.4.0.0
Dependency mtl -any: using mtl-2.2.1
Dependency process -any: using process-1.2.3.0
Dependency template-haskell -any: using template-haskell-2.10.0.0
Dependency temporary -any: using temporary-1.2.0.3
Dependency transformers -any: using transformers-0.4.2.0
Using Cabal-1.22.2.0 compiled by ghc-7.10
Using compiler: ghc-7.10.1
Using install prefix:
/nix/store/lav915naiz6iqpsg8ssjqdw29wmwn649-haskell-cabal-helper-0.3.4.0
Binaries installed in:
/nix/store/lav915naiz6iqpsg8ssjqdw29wmwn649-haskell-cabal-helper-0.3.4.0/bin
Libraries installed in:
/nix/store/lav915naiz6iqpsg8ssjqdw29wmwn649-haskell-cabal-helper-0.3.4.0/lib/ghc-7.10.1/cabal-helper-0.3.4.0
Private binaries installed in:
/nix/store/lav915naiz6iqpsg8ssjqdw29wmwn649-haskell-cabal-helper-0.3.4.0/libexec
Data files installed in:
/nix/store/lav915naiz6iqpsg8ssjqdw29wmwn649-haskell-cabal-helper-0.3.4.0/share/x86_64-linux-ghc-7.10.1/cabal-helper-0.3.4.0
Documentation installed in:
/nix/store/lav915naiz6iqpsg8ssjqdw29wmwn649-haskell-cabal-helper-0.3.4.0/share/doc/x86_64-linux-ghc-7.10.1/cabal-helper-0.3.4.0
Configuration files installed in:
/nix/store/lav915naiz6iqpsg8ssjqdw29wmwn649-haskell-cabal-helper-0.3.4.0/etc
No alex found
Using ar found on system at:
/nix/store/1j0vizfh6kalnkxjbchladh2f2q3wrgf-binutils-2.23.1/bin/ar
No c2hs found
No cpphs found
Using gcc version 4.8.4 given by user at:
/nix/store/qq15h6yahg9xjgnm55l66rsyp0bw2hix-gcc-wrapper-4.8.4/bin/gcc
Using ghc version 7.10.1 found on system at:
/nix/store/x6vp7154r4m8hc7fhgngakkbg8y8pqnm-ghc-7.10.1/bin/ghc
Using ghc-pkg version 7.10.1 found on system at:
/nix/store/x6vp7154r4m8hc7fhgngakkbg8y8pqnm-ghc-7.10.1/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.16.0 found on system at:
/nix/store/x6vp7154r4m8hc7fhgngakkbg8y8pqnm-ghc-7.10.1/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/x6vp7154r4m8hc7fhgngakkbg8y8pqnm-ghc-7.10.1/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/x6vp7154r4m8hc7fhgngakkbg8y8pqnm-ghc-7.10.1/bin/hsc2hs
Using hscolour version 1.22 found on system at:
/nix/store/dn0ndwzsiaj927l1v2a8qnsiw0rwsn06-hscolour-1.22/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/qq15h6yahg9xjgnm55l66rsyp0bw2hix-gcc-wrapper-4.8.4/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip version 2.23 found on system at:
/nix/store/1j0vizfh6kalnkxjbchladh2f2q3wrgf-binutils-2.23.1/bin/strip
Using tar found on system at:
/nix/store/s16y2pk8lljsm37b55h2dsl6gpbsb62g-gnutar-1.27.1/bin/tar
No uhc found
building
Building cabal-helper-0.3.4.0...
Preprocessing library cabal-helper-0.3.4.0...
[1 of 3] Compiling CabalHelper.Types ( CabalHelper/Types.hs, dist/build/CabalHelper/Types.o )
[2 of 3] Compiling Paths_cabal_helper ( dist/build/autogen/Paths_cabal_helper.hs, dist/build/Paths_cabal_helper.o )
[3 of 3] Compiling Distribution.Helper ( Distribution/Helper.hs, dist/build/Distribution/Helper.o )
In-place registering cabal-helper-0.3.4.0...
Preprocessing executable 'cabal-helper-wrapper' for cabal-helper-0.3.4.0...
[1 of 5] Compiling CabalHelper.GuessGhc ( CabalHelper/GuessGhc.hs, dist/build/cabal-helper-wrapper/cabal-helper-wrapper-tmp/CabalHelper/GuessGhc.dyn_o )
[2 of 5] Compiling CabalHelper.Common ( CabalHelper/Common.hs, dist/build/cabal-helper-wrapper/cabal-helper-wrapper-tmp/CabalHelper/Common.dyn_o )

CabalHelper/Common.hs:20:1: Warning:
    The import of ‘Control.Applicative’ is redundant
      except perhaps to import instances from ‘Control.Applicative’
    To import instances alone, use: import Control.Applicative()
[3 of 5] Compiling CabalHelper.Data ( CabalHelper/Data.hs, dist/build/cabal-helper-wrapper/cabal-helper-wrapper-tmp/CabalHelper/Data.dyn_o )

CabalHelper/Data.hs:22:1: Warning:
    The import of ‘Data.Functor’ is redundant
      except perhaps to import instances from ‘Data.Functor’
    To import instances alone, use: import Data.Functor()
[4 of 5] Compiling Paths_cabal_helper ( dist/build/autogen/Paths_cabal_helper.hs, dist/build/cabal-helper-wrapper/cabal-helper-wrapper-tmp/Paths_cabal_helper.dyn_o )
[5 of 5] Compiling Main             ( CabalHelper/Wrapper.hs, dist/build/cabal-helper-wrapper/cabal-helper-wrapper-tmp/Main.dyn_o )

CabalHelper/Wrapper.hs:20:1: Warning:
    The import of ‘Control.Applicative’ is redundant
      except perhaps to import instances from ‘Control.Applicative’
    To import instances alone, use: import Control.Applicative()

CabalHelper/Wrapper.hs:193:28: Warning:
    Defined but not used: ‘distdir’
[4 of 5] Compiling CabalHelper.Data ( CabalHelper/Data.hs, dist/build/cabal-helper-wrapper/cabal-helper-wrapper-tmp/CabalHelper/Data.dyn_o )

CabalHelper/Data.hs:22:1: Warning:
    The import of ‘Data.Functor’ is redundant
      except perhaps to import instances from ‘Data.Functor’
    To import instances alone, use: import Data.Functor()
Linking dist/build/cabal-helper-wrapper/cabal-helper-wrapper ...
Preprocessing test suite 'spec' for cabal-helper-0.3.4.0...
[1 of 1] Compiling Main             ( tests/Spec.hs, dist/build/spec/spec-tmp/Main.dyn_o )

tests/Spec.hs:3:1: Warning:
    Top-level binding with no type signature: main :: IO ()
Linking dist/build/spec/spec ...
running tests
Running 1 test suites...
Test suite spec: RUNNING...
cabal-helper-wrapper: /homeless-shelter: createDirectory: permission denied (Permission denied)
spec: readCreateProcess: /tmp/nix-build-haskell-cabal-helper-0.3.4.0.drv-0/cabal-helper-0.3.4.0/dist/build/cabal-helper-wrapper/cabal-helper-wrapper "./dist" "write-autogen-files" (exit 1): failed
Test suite spec: FAIL
Test suite logged to: dist/test/cabal-helper-0.3.4.0-spec.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for ‘/nix/store/v5k6zkzx79ihssdzg4rkk8q23q52xxqx-haskell-cabal-helper-0.3.4.0.drv’ failed with exit code 1
error: build of ‘/nix/store/v5k6zkzx79ihssdzg4rkk8q23q52xxqx-haskell-cabal-helper-0.3.4.0.drv’ failed

```
cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7793
