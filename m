From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building nixpkgs.haskell.packages.ghcjs.distributive fails
Date: Sun, 10 Jun 2018 19:08:33 +0000
Message-ID: <41806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41806
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am getting this error building haskell.packages.ghcjs.distributive:
```
setupCompilerEnvironmentPhase
Build with /nix/store/xxfi11182zb2wqnmr0rkf0fdvhvqnlf2-ghcjs-8.2.0.1.
unpacking sources
unpacking source archive /nix/store/gdp22vlxb63nnvzljada3smqn1rmigzb-distributive-0.5.3.tar.gz
source root is distributive-0.5.3
setting SOURCE_DATE_EPOCH to timestamp 1501288672 of file distributive-0.5.3/travis-cabal-apt-install
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/distributive-0.5.3/revision/5.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/tmp/nix-build-distributive-0.5.3.drv-0/package.conf.d -j8 -threaded
GHC_PACKAGE_PATH=/private/tmp/nix-build-distributive-0.5.3.drv-0/setup-package.conf.d:
[1 of 2] Compiling Warning          ( Warning.hs, /private/tmp/nix-build-distributive-0.5.3.drv-0/Warning.o )
[2 of 2] Compiling Main             ( Setup.lhs, /private/tmp/nix-build-distributive-0.5.3.drv-0/Main.o )

Setup.lhs:24:1: warning: [-Wdeprecations]
    Module ‘Warning’:
      You are configuring this package without cabal-doctest installed.
      The doctests test-suite will not work as a result.
      To fix this, install cabal-doctest before configuring.
   |
24 | import Warning ()
   | ^^^^^^^^^^^^^^^^^
Linking Setup ...
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
configuring
configureFlags: --verbose --prefix=/nix/store/dz49icx5lkksbky7fgrinhzjpyjphasc-distributive-0.5.3 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/ll691vkh5irbv9qdnrb92rlw3556zbyn-distributive-0.5.3-doc/share/doc --with-gcc=clang --package-db=/private/tmp/nix-build-distributive-0.5.3.drv-0/package.conf.d --ghc-option=-j8 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --disable-executable-dynamic --disable-tests --enable-library-vanilla --enable-library-for-ghci --ghcjs --extra-lib-dirs=/nix/store/35xk6whynq4sknznqw62x35dhp20rqmw-cabal-doctest-1.0.6/lib --extra-include-dirs=/nix/store/h29q6yii1cdrz7w9cq65ik369gkiwd1m-libc++-5.0.2/include --extra-lib-dirs=/nix/store/h29q6yii1cdrz7w9cq65ik369gkiwd1m-libc++-5.0.2/lib --extra-lib-dirs=/nix/store/g1nsngygy7j32f9z2fv5smklm9pwcqhz-ncurses-6.1/lib --extra-lib-dirs=/nix/store/7jdxjpy1p5ynl9qrr3ymx01973a1abf6-gmp-6.1.2/lib --extra-include-dirs=/nix/store/cc41cswa5midcwl3p4g1wxnn43ys1zfc-libiconv-osx-10.11.6/include --extra-lib-dirs=/nix/store/cc41cswa5midcwl3p4g1wxnn43ys1zfc-libiconv-osx-10.11.6/lib --extra-framework-dirs=/nix/store/9da9xmc1pwzqf6ahmclg56js55nyg5ah-CF-osx-10.10.5/Library/Frameworks
Configuring distributive-0.5.3...
Flags chosen: tagged=True, semigroups=True
Dependency base ==4.*: using base-4.10.1.0
Dependency base-orphans >=0.5.2 && <1: using base-orphans-0.7
Dependency tagged >=0.7 && <1: using tagged-0.8.5
Dependency transformers >=0.2 && <0.6: using transformers-0.5.2.0
Dependency transformers-compat >=0.3 && <1: using transformers-compat-0.5.1.4
Source component graph: component lib
Configured component graph:
    component distributive-0.5.3-9wERQg7K8jyA6SgZYWDfBN
        include base-4.10.1.0
        include base-orphans-0.7-2XyGKJbZ0tFRlibTJmrXi
        include transformers-0.5.2.0
        include transformers-compat-0.5.1.4-EFxO4sa1gaR4ZJSTM5ZOeh
        include tagged-0.8.5-DFDUhteBUV67fGgw064nCS
Linked component graph:
    unit distributive-0.5.3-9wERQg7K8jyA6SgZYWDfBN
        include base-4.10.1.0
        include base-orphans-0.7-2XyGKJbZ0tFRlibTJmrXi
        include transformers-0.5.2.0
        include transformers-compat-0.5.1.4-EFxO4sa1gaR4ZJSTM5ZOeh
        include tagged-0.8.5-DFDUhteBUV67fGgw064nCS
        Data.Distributive=distributive-0.5.3-9wERQg7K8jyA6SgZYWDfBN:Data.Distributive,Data.Distributive.Generic=distributive-0.5.3-9wERQg7K8jyA6SgZYWDfBN:Data.Distributive.Generic
Ready component graph:
    definite distributive-0.5.3-9wERQg7K8jyA6SgZYWDfBN
        depends base-4.10.1.0
        depends base-orphans-0.7-2XyGKJbZ0tFRlibTJmrXi
        depends transformers-0.5.2.0
        depends transformers-compat-0.5.1.4-EFxO4sa1gaR4ZJSTM5ZOeh
        depends tagged-0.8.5-DFDUhteBUV67fGgw064nCS
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package transformers (transformers-0.5.2.0) requires base-4.10.1.0
      package distributive (distributive-0.5.3) requires base-4.10.1.0
      package transformers-compat (transformers-compat-0.5.1.4-EFxO4sa1gaR4ZJSTM5ZOeh) requires base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1
      package transformers (transformers-0.5.2.0-HtEf5nV5vOXJgl7pipqNkj) requires base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1
      package template-haskell (template-haskell-2.12.0.0-Eyc5VNYLRr62krNFdMFA2P) requires base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1
      package tagged (tagged-0.8.5-DFDUhteBUV67fGgw064nCS) requires base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1
      package pretty (pretty-1.1.3.3-C0ohXD3PAbYEH1bCEDflEy) requires base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1
      package ghc-boot-th (ghc-boot-th-8.2.2-DTRLqtrKgRNDP2PY9r0n5) requires base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1
      package deepseq (deepseq-1.4.3.0-CGHPJ73R5W952UnsBn6B8R) requires base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1
      package base-orphans (base-orphans-0.7-2XyGKJbZ0tFRlibTJmrXi) requires base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1
      package array (array-0.5.2.0-IVj6PzCng6rEeSmnkJVc4c) requires base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1
      package integer-gmp (integer-gmp-1.0.1.0) requires ghc-prim-0.5.1.1
      package base (base-4.10.1.0) requires ghc-prim-0.5.1.1
      package transformers-compat (transformers-compat-0.5.1.4-EFxO4sa1gaR4ZJSTM5ZOeh) requires ghc-prim-0.5.1.1-7UiAmegvHVuFzwVDFOv8fE
      package pretty (pretty-1.1.3.3-C0ohXD3PAbYEH1bCEDflEy) requires ghc-prim-0.5.1.1-7UiAmegvHVuFzwVDFOv8fE
      package integer-gmp (integer-gmp-1.0.1.0-ESU36R2qYi71eTQfsks4mM) requires ghc-prim-0.5.1.1-7UiAmegvHVuFzwVDFOv8fE
      package base-orphans (base-orphans-0.7-2XyGKJbZ0tFRlibTJmrXi) requires ghc-prim-0.5.1.1-7UiAmegvHVuFzwVDFOv8fE
      package base (base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1) requires ghc-prim-0.5.1.1-7UiAmegvHVuFzwVDFOv8fE
      package base (base-4.10.1.0) requires integer-gmp-1.0.1.0
      package base (base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1) requires integer-gmp-1.0.1.0-ESU36R2qYi71eTQfsks4mM
      package distributive (distributive-0.5.3) requires transformers-0.5.2.0
      package transformers-compat (transformers-compat-0.5.1.4-EFxO4sa1gaR4ZJSTM5ZOeh) requires transformers-0.5.2.0-HtEf5nV5vOXJgl7pipqNkj
      package tagged (tagged-0.8.5-DFDUhteBUV67fGgw064nCS) requires transformers-0.5.2.0-HtEf5nV5vOXJgl7pipqNkj
Using Cabal-2.0.1.0 compiled by ghc-8.2
Using compiler: ghcjs-8.2.0.1
Using install prefix:
/nix/store/dz49icx5lkksbky7fgrinhzjpyjphasc-distributive-0.5.3
Executables installed in:
/nix/store/dz49icx5lkksbky7fgrinhzjpyjphasc-distributive-0.5.3/bin
Libraries installed in:
/nix/store/dz49icx5lkksbky7fgrinhzjpyjphasc-distributive-0.5.3/lib/ghcjs-8.2.0.1/distributive-0.5.3
Dynamic Libraries installed in:
/nix/store/dz49icx5lkksbky7fgrinhzjpyjphasc-distributive-0.5.3/lib/ghcjs-8.2.0.1/x86_64-linux-ghcjs-8.2.0.1-ghc8_2_2
Private executables installed in:
/nix/store/dz49icx5lkksbky7fgrinhzjpyjphasc-distributive-0.5.3/libexec/x86_64-linux-ghcjs-8.2.0.1-ghc8_2_2/distributive-0.5.3
Data files installed in:
/nix/store/dz49icx5lkksbky7fgrinhzjpyjphasc-distributive-0.5.3/share/x86_64-linux-ghcjs-8.2.0.1-ghc8_2_2/distributive-0.5.3
Documentation installed in:
/nix/store/ll691vkh5irbv9qdnrb92rlw3556zbyn-distributive-0.5.3-doc/share/doc
Configuration files installed in:
/nix/store/dz49icx5lkksbky7fgrinhzjpyjphasc-distributive-0.5.3/etc
No alex found
Using ar found on system at:
/nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 4.2.1 given by user at:
/nix/store/1raxjnnz5fzjl216r6w9bffprqqxw3jr-clang-wrapper-5.0.2/bin/clang
Using ghc version 8.2.2 found on system at:
/nix/store/0a296z0xj0skaijjxgxnv0hdrdl8bxvg-ghc-8.2.2/bin/ghc
Using ghc-pkg version 8.2.2 found on system at:
/nix/store/0a296z0xj0skaijjxgxnv0hdrdl8bxvg-ghc-8.2.2/bin/ghc-pkg
Using ghcjs version 8.2.0.1 found on system at:
/nix/store/xxfi11182zb2wqnmr0rkf0fdvhvqnlf2-ghcjs-8.2.0.1/bin/ghcjs
Using ghcjs-pkg version 8.2.2 found on system at:
/nix/store/xxfi11182zb2wqnmr0rkf0fdvhvqnlf2-ghcjs-8.2.0.1/bin/ghcjs-pkg
No greencard found
Using haddock version 2.18.1 found on system at:
/nix/store/xxfi11182zb2wqnmr0rkf0fdvhvqnlf2-ghcjs-8.2.0.1/bin/haddock-ghcjs
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/0a296z0xj0skaijjxgxnv0hdrdl8bxvg-ghc-8.2.2/bin/hpc
Using hsc2hs version 0.68.2 found on system at:
/nix/store/xxfi11182zb2wqnmr0rkf0fdvhvqnlf2-ghcjs-8.2.0.1/bin/hsc2hs-ghcjs
Using hscolour version 1.24 found on system at:
/nix/store/w0fn0gd424b0xgpizqcyqag0vlylsfbk-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/1raxjnnz5fzjl216r6w9bffprqqxw3jr-clang-wrapper-5.0.2/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using runghc version 8.2.2 found on system at:
/nix/store/0a296z0xj0skaijjxgxnv0hdrdl8bxvg-ghc-8.2.2/bin/runghc
Using strip found on system at:
/nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
Using tar found on system at:
/nix/store/3wjxhr0q0a68zvb0kvf8ars7valvpcq3-gnutar-1.30/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal
builder for '/nix/store/x0dk51raknzq0k1zp1ga4jg97kd04z8z-distributive-0.5.3.drv' failed with exit code 
```
Does anyone know what could be causing this? It appears to be a mismatch with base versions - but they should be compatible right?

/cc @peti @ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41806
