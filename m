From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.hsdev is broken in 16.09
Date: Fri, 07 Oct 2016 14:39:33 +0000
Message-ID: <19330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19330
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`env NIX_PATH=nixpkgs=$HOME/nix/channels/16.09 NIXPKGS_CONFIG= nix-shell -p haskellPackages.hsdev`
```
these derivations will be built:
  /nix/store/66sfwvpc6kskxqbmgcmadxpin39qfnn1-hsdev-0.2.1.0.drv
building path(s) ‘/nix/store/l5sylhl4cg1w7as54ps9yqq0fsjgcbjj-hsdev-0.2.1.0’
setupCompilerEnvironmentPhase
Build with /nix/store/r6n3qv0cyjsz8pcb4xdllssddgbk6s88-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/vv96i30j7mbgcmp7mvsgnq6af4s33w40-hsdev-0.2.1.0.tar.gz
source root is hsdev-0.2.1.0
setting SOURCE_DATE_EPOCH to timestamp 1474922317 of file hsdev-0.2.1.0/tools/Tool.hs
patching sources
Run jailbreak-cabal to lift version restrictions on build inputs.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-hsdev-0.2.1.0.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-hsdev-0.2.1.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/l5sylhl4cg1w7as54ps9yqq0fsjgcbjj-hsdev-0.2.1.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-hsdev-0.2.1.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/l5sylhl4cg1w7as54ps9yqq0fsjgcbjj-hsdev-0.2.1.0/lib/ghc-8.0.1/hsdev-0.2.1.0 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring hsdev-0.2.1.0...
Dependency Cabal -any: using Cabal-1.24.0.0
Dependency HTTP -any: using HTTP-4000.3.3
Dependency aeson -any: using aeson-0.11.2.1
Dependency aeson-lens -any: using aeson-lens-0.5.0.0
Dependency aeson-pretty -any: using aeson-pretty-0.8.2
Dependency array -any: using array-0.5.1.1
Dependency async -any: using async-2.1.0
Dependency attoparsec -any: using attoparsec-0.13.1.0
Dependency base -any: using base-4.9.0.0
Dependency bytestring -any: using bytestring-0.10.8.1
Dependency containers -any: using containers-0.5.7.1
Dependency cpphs -any: using cpphs-1.20.2
Dependency data-default -any: using data-default-0.7.1.1
Dependency deepseq -any: using deepseq-1.4.2.0
Dependency directory -any: using directory-1.2.6.2
Dependency exceptions -any: using exceptions-0.8.3
Dependency filepath -any: using filepath-1.4.1.0
Dependency fsnotify -any: using fsnotify-0.2.1
Dependency ghc >=8.0.0 && <8.1.0: using ghc-8.0.1
Dependency ghc-boot -any: using ghc-boot-8.0.1
Dependency ghc-paths -any: using ghc-paths-0.1.0.9
Dependency ghc-syb-utils -any: using ghc-syb-utils-0.2.3
Dependency haddock-api >=2.17.0 && <2.18.0: using haddock-api-2.17.3
Dependency haskell-src-exts -any: using haskell-src-exts-1.17.1
Dependency hdocs -any: using hdocs-0.5.0.1
Dependency hformat -any: using hformat-0.1.0.1
Dependency hlint -any: using hlint-1.9.35
Dependency hsdev -any: using hsdev-0.2.1.0
Dependency hspec -any: using hspec-2.2.3
Dependency lens -any: using lens-4.14
Dependency lifted-base -any: using lifted-base-0.2.3.8
Dependency monad-control -any: using monad-control-1.0.1.0
Dependency monad-loops -any: using monad-loops-0.4.3
Dependency mtl -any: using mtl-2.2.1
Dependency network -any: using network-2.6.3.1
Dependency optparse-applicative -any: using optparse-applicative-0.12.1.0
Dependency process -any: using process-1.4.2.0
Dependency regex-pcre-builtin -any: using regex-pcre-builtin-0.94.4.8.8.35
Dependency scientific -any: using scientific-0.3.4.9
Dependency simple-log -any: using simple-log-0.4.0
Dependency syb -any: using syb-0.6
Dependency template-haskell -any: using template-haskell-2.11.0.0
Dependency text -any: using text-1.2.2.1
Dependency text-region -any: using text-region-0.1.0.1
Dependency time -any: using time-1.6.0.1
Dependency transformers -any: using transformers-0.5.2.0
Dependency transformers-base -any: using transformers-base-0.4.4
Dependency uniplate -any: using uniplate-1.6.12
Dependency unix >=2.7.0: using unix-2.7.2.0
Dependency unordered-containers -any: using unordered-containers-0.2.7.1
Dependency vector -any: using vector-0.11.0.0
Using Cabal-1.24.0.0 compiled by ghc-8.0
Using compiler: ghc-8.0.1
Using install prefix:
/nix/store/l5sylhl4cg1w7as54ps9yqq0fsjgcbjj-hsdev-0.2.1.0
Binaries installed in:
/nix/store/l5sylhl4cg1w7as54ps9yqq0fsjgcbjj-hsdev-0.2.1.0/bin
Libraries installed in:
/nix/store/l5sylhl4cg1w7as54ps9yqq0fsjgcbjj-hsdev-0.2.1.0/lib/ghc-8.0.1/hsdev-0.2.1.0
Private binaries installed in:
/nix/store/l5sylhl4cg1w7as54ps9yqq0fsjgcbjj-hsdev-0.2.1.0/libexec
Data files installed in:
/nix/store/l5sylhl4cg1w7as54ps9yqq0fsjgcbjj-hsdev-0.2.1.0/share/x86_64-linux-ghc-8.0.1/hsdev-0.2.1.0
Documentation installed in:
/nix/store/l5sylhl4cg1w7as54ps9yqq0fsjgcbjj-hsdev-0.2.1.0/share/doc/x86_64-linux-ghc-8.0.1/hsdev-0.2.1.0
Configuration files installed in:
/nix/store/l5sylhl4cg1w7as54ps9yqq0fsjgcbjj-hsdev-0.2.1.0/etc
No alex found
Using ar found on system at:
/nix/store/nm9r5lymydnsrlxjn30ym2kix6mbyr19-binutils-2.27/bin/ar
No c2hs found
Using cpphs version 1.20.2 found on system at:
/nix/store/h13p7qyymhyr8n8x0khdv1j8zp6gmpgv-cpphs-1.20.2/bin/cpphs
Using gcc version 5.4.0 given by user at:
/nix/store/vkrfglhfmmnk84qidvvxb7pq3wf1mcn2-gcc-wrapper-5.4.0/bin/gcc
Using ghc version 8.0.1 found on system at:
/nix/store/r6n3qv0cyjsz8pcb4xdllssddgbk6s88-ghc-8.0.1/bin/ghc
Using ghc-pkg version 8.0.1 found on system at:
/nix/store/r6n3qv0cyjsz8pcb4xdllssddgbk6s88-ghc-8.0.1/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.17.2 found on system at:
/nix/store/r6n3qv0cyjsz8pcb4xdllssddgbk6s88-ghc-8.0.1/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/r6n3qv0cyjsz8pcb4xdllssddgbk6s88-ghc-8.0.1/bin/hpc
Using hsc2hs version 0.68 found on system at:
/nix/store/r6n3qv0cyjsz8pcb4xdllssddgbk6s88-ghc-8.0.1/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/5jp7vzhj1mxsb7qmdc8qaygp6m1saarj-hscolour-1.24.1/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/vkrfglhfmmnk84qidvvxb7pq3wf1mcn2-gcc-wrapper-5.4.0/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip version 2.27 found on system at:
/nix/store/nm9r5lymydnsrlxjn30ym2kix6mbyr19-binutils-2.27/bin/strip
Using tar found on system at:
/nix/store/fs8qx9alnwxankf6jn09lraqan6diwf3-gnutar-1.29/bin/tar
No uhc found
building
Building hsdev-0.2.1.0...
Preprocessing library hsdev-0.2.1.0...
[ 1 of 62] Compiling HsDev.Tools.Ghc.Prelude ( src/HsDev/Tools/Ghc/Prelude.hs, dist/build/HsDev/Tools/Ghc/Prelude.o )
[ 2 of 62] Compiling HsDev.Tools.Ghc.MGhc ( src/HsDev/Tools/Ghc/MGhc.hs, dist/build/HsDev/Tools/Ghc/MGhc.o )

src/HsDev/Tools/Ghc/MGhc.hs:65:190: error:
    • No instance for (MonadLog
                         (ReaderT (Maybe FilePath) (StateT (SessionState s) m)))
        arising from the 'deriving' clause of a data type declaration
      Possible fix:
        use a standalone 'deriving instance' declaration,
          so you can specify the instance context yourself
    • When deriving the instance for (MonadLog (MGhcT s m))
builder for ‘/nix/store/66sfwvpc6kskxqbmgcmadxpin39qfnn1-hsdev-0.2.1.0.drv’ failed with exit code 1
error: build of ‘/nix/store/66sfwvpc6kskxqbmgcmadxpin39qfnn1-hsdev-0.2.1.0.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19330
