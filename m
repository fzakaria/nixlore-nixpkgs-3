From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: Feldspar does not compile with Syntactic >= 2.0
Date: Thu, 01 Oct 2015 08:16:03 +0000
Message-ID: <10164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10164
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I recently tried the Haskell package of Feldspar. It did not compile with the current unstable channel. The compilation logs below say that it uses Syntactic 2.1 as a dependency, but the Feldspar [cabal](https://hackage.haskell.org/package/feldspar-language) file clearly restricts the version of Syntactic to be `< 1.12`.

@peti, why does the nix package for Feldspar ignore the version bounds in the cabal file? And is there an easy fix for these kinds of issues? I would like to offer my help to fix these.

Best,
Sven
##### Compilation log:
```
$ nix-shell -p haskellPackages.feldspar-language
building path(s) ‘/nix/store/742w8arafi2xzlysh19xfh2xy10lzq67-feldspar-language-0.7’
setupCompilerEnvironmentPhase
Build with /nix/store/7hnlpxpmpka84zrhyq7z11bs0q3vgak1-ghc-7.10.2.
unpacking sources
unpacking source archive /nix/store/rssbr6l650mrh93r1s9082n9vizl31qm-feldspar-language-0.7.tar.gz
source root is feldspar-language-0.7
patching sources
Run jailbreak-cabal to lift version restrictions on build inputs.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-feldspar-language-0.7.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-feldspar-language-0.7.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/742w8arafi2xzlysh19xfh2xy10lzq67-feldspar-language-0.7 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-feldspar-language-0.7.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/742w8arafi2xzlysh19xfh2xy10lzq67-feldspar-language-0.7/lib/ghc-7.10.2/feldspar-language-0.7 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring feldspar-language-0.7...
Dependency QuickCheck -any: using QuickCheck-2.8.1
Dependency array -any: using array-0.5.1.0
Dependency base -any: using base-4.8.1.0
Dependency bytestring -any: using bytestring-0.10.6.0
Dependency containers -any: using containers-0.5.6.2
Dependency data-default -any: using data-default-0.5.3
Dependency data-hash -any: using data-hash-0.2.0.1
Dependency data-lens -any: using data-lens-2.10.7
Dependency deepseq -any: using deepseq-1.4.1.1
Dependency feldspar-language -any: using feldspar-language-0.7
Dependency monad-par -any: using monad-par-0.3.4.7
Dependency mtl -any: using mtl-2.2.1
Dependency patch-combinators -any: using patch-combinators-0.2.2
Dependency random -any: using random-1.1
Dependency syntactic -any: using syntactic-2.1
Dependency tagged -any: using tagged-0.8.1
Dependency tasty -any: using tasty-0.10.1.2
Dependency tasty-golden -any: using tasty-golden-2.3.0.1
Dependency tasty-quickcheck -any: using tasty-quickcheck-0.8.3.2
Dependency tasty-th -any: using tasty-th-0.1.3
Dependency tuple -any: using tuple-0.3.0.2
Dependency utf8-string -any: using utf8-string-1.0.1.1
Using Cabal-1.22.4.0 compiled by ghc-7.10
Using compiler: ghc-7.10.2
Using install prefix:
/nix/store/742w8arafi2xzlysh19xfh2xy10lzq67-feldspar-language-0.7
Binaries installed in:
/nix/store/742w8arafi2xzlysh19xfh2xy10lzq67-feldspar-language-0.7/bin
Libraries installed in:
/nix/store/742w8arafi2xzlysh19xfh2xy10lzq67-feldspar-language-0.7/lib/ghc-7.10.2/feldspar-language-0.7
Private binaries installed in:
/nix/store/742w8arafi2xzlysh19xfh2xy10lzq67-feldspar-language-0.7/libexec
Data files installed in:
/nix/store/742w8arafi2xzlysh19xfh2xy10lzq67-feldspar-language-0.7/share/x86_64-linux-ghc-7.10.2/feldspar-language-0.7
Documentation installed in:
/nix/store/742w8arafi2xzlysh19xfh2xy10lzq67-feldspar-language-0.7/share/doc/x86_64-linux-ghc-7.10.2/feldspar-language-0.7
Configuration files installed in:
/nix/store/742w8arafi2xzlysh19xfh2xy10lzq67-feldspar-language-0.7/etc
No alex found
Using ar found on system at:
/nix/store/kxf1p7l7lgm6j5mjzkiwcwzc98s9f1az-binutils-2.23.1/bin/ar
No c2hs found
No cpphs found
Using gcc version 4.9.3 given by user at:
/nix/store/4n9yj90rdggqcx34ylbshryg3rf9cqpj-gcc-wrapper-4.9.3/bin/gcc
Using ghc version 7.10.2 found on system at:
/nix/store/7hnlpxpmpka84zrhyq7z11bs0q3vgak1-ghc-7.10.2/bin/ghc
Using ghc-pkg version 7.10.2 found on system at:
/nix/store/7hnlpxpmpka84zrhyq7z11bs0q3vgak1-ghc-7.10.2/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.16.1 found on system at:
/nix/store/7hnlpxpmpka84zrhyq7z11bs0q3vgak1-ghc-7.10.2/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/7hnlpxpmpka84zrhyq7z11bs0q3vgak1-ghc-7.10.2/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/7hnlpxpmpka84zrhyq7z11bs0q3vgak1-ghc-7.10.2/bin/hsc2hs
Using hscolour version 1.22 found on system at:
/nix/store/695n1l1hm2sg02qam4vjxmsclsxd6sfz-hscolour-1.23/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/4n9yj90rdggqcx34ylbshryg3rf9cqpj-gcc-wrapper-4.9.3/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip version 2.23 found on system at:
/nix/store/kxf1p7l7lgm6j5mjzkiwcwzc98s9f1az-binutils-2.23.1/bin/strip
Using tar found on system at:
/nix/store/mld9mwhxzrvj828h17cl384alk250h7i-gnutar-1.28/bin/tar
No uhc found
building
Building feldspar-language-0.7...
Preprocessing library feldspar-language-0.7...

src/Feldspar/Core/Interpretation/Typed.hs:7:14: Warning:
    -XOverlappingInstances is deprecated: instead use per-instance pragmas OVERLAPPING/OVERLAPPABLE/OVERLAPS

src/Feldspar/Core/Frontend/SourceInfo.hs:29:14: Warning:
    -XOverlappingInstances is deprecated: instead use per-instance pragmas OVERLAPPING/OVERLAPPABLE/OVERLAPS

src/Feldspar/Core/Frontend.hs:10:14: Warning:
    -XOverlappingInstances is deprecated: instead use per-instance pragmas OVERLAPPING/OVERLAPPABLE/OVERLAPS

src/Feldspar/Core/Constructs/Array.hs:45:8:
    Could not find module ‘Language.Syntactic.Constructs.Binding.HigherOrder’
    Use -v to see a list of the files searched for.

src/Feldspar/Core/Constructs/Condition.hs:45:8:
    Could not find module ‘Language.Syntactic.Constructs.Condition’
    Use -v to see a list of the files searched for.

src/Feldspar/Core/Constructs/Mutable.hs:52:8:
    Could not find module ‘Language.Syntactic.Constructs.Monad’
    Use -v to see a list of the files searched for.

src/Feldspar/Core/Constructs/SourceInfo.hs:44:8:
    Could not find module ‘Language.Syntactic.Constructs.Identity’
    Use -v to see a list of the files searched for.

src/Feldspar/Core/Constructs/Tuple.hs:46:8:
    Could not find module ‘Language.Syntactic.Constructs.Tuple’
    Use -v to see a list of the files searched for.

src/Feldspar/Core/Frontend.hs:100:8:
    Could not find module ‘Language.Syntactic.Sharing.SimpleCodeMotion’
    Use -v to see a list of the files searched for.

src/Feldspar/Core/Frontend/Mutable.hs:43:8:
    Could not find module ‘Language.Syntactic.Frontend.Monad’
    Use -v to see a list of the files searched for.

src/Feldspar/Core/Frontend/Tuple.hs:38:8:
    Could not find module ‘Language.Syntactic.Frontend.TupleConstrained’
    Use -v to see a list of the files searched for.

src/Feldspar/Core/Interpretation.hs:95:8:
    Could not find module ‘Language.Syntactic.Constructs.Literal’
    Use -v to see a list of the files searched for.

src/Feldspar/Core/Interpretation.hs:96:8:
    Could not find module ‘Language.Syntactic.Constructs.Binding’
    Use -v to see a list of the files searched for.

src/Feldspar/Core/Interpretation/Typed.hs:17:8:
    Could not find module ‘Language.Syntactic’
    Use -v to see a list of the files searched for.

src/Feldspar/Core/Interpretation/Typed.hs:18:8:
    Could not find module ‘Language.Syntactic.Constructs.Decoration’
    Use -v to see a list of the files searched for.

src/Feldspar/Repa.hs:40:8:
    Could not find module ‘Language.Syntactic.Sugar’
    Perhaps you meant
      Data.Syntactic.Sugar (from syntactic-2.1@synta_7xFQz4A1gCkA4YEClkFQLf)
    Use -v to see a list of the files searched for.
builder for ‘/nix/store/k0z649hahr8zzajpb9shsfg4g533gzfj-feldspar-language-0.7.drv’ failed with exit code 1
error: build of ‘/nix/store/k0z649hahr8zzajpb9shsfg4g533gzfj-feldspar-language-0.7.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10164
