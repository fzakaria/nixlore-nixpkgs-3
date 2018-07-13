From: "TealG" <TealG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idris package build failure
Date: Fri, 13 Jul 2018 19:32:51 +0000
Message-ID: <43493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43493
X-GitHub-Login: TealG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building an idris package using idris-1.3.0 on the master branch fails with the following.
```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package text (text-1.2.3.0) requires binary-0.8.5.1
      package zip-archive (zip-archive-0.3.3) requires binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc
```
and
```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package text (text-1.2.3.0) requires binary-0.8.5.1
      package vector-binary-instances (vector-binary-instances-0.2.4) requires binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc

```
leading to
```
*** abort because of serious configure-time warning from Cabal
```
Note that all require the `binary-0.8.5.1` package, but the `zip-archive` and `vectory-binary-instances` packages have it with an additional component after the version number, while the `text` package has it without.

The same thing on the `18.03` branch builds fine, does not have this issue.

### Steps to reproduce

`default.nix`
```
with import <nixpkgs> {};

idrisPackages.build-idris-package {
  name = "test-pkg";
  version = "dev";
  src = ./.;
  meta = {};
}
```
```
> nix-build -I nixpkgs=https://github.com/nixos/nixpkgs/archive/5457be89fe65e302b0fefcbacbcdd52ef27f1c70.tar.gz

these derivations will be built:
  /nix/store/0cica7ng0h86qaxb3adfwj1dcz5543z1-zip-archive-0.3.3.drv
  /nix/store/2cnlmkxrww8ny7rcc4dpn0dfjccwnz5r-vector-binary-instances-0.2.4.drv
  /nix/store/4arm6nw1fyi9ir6xz5dxr9bzjhzaxhvm-uuid-types-1.0.3.drv
  /nix/store/j1fl8gia0lapgfa4dii6m3rjdzhnapfd-scientific-0.3.6.2.drv
  /nix/store/5435zl8a1g24lra6ddw1pf4iq01pxs3a-megaparsec-6.5.0.drv
  /nix/store/mnn7gab0r7anm71hm3351cyrxmcnlpgm-attoparsec-0.13.2.2.drv
  /nix/store/zfy950dmisfp238wqhrxdp9wvxrdg47n-quickcheck-instances-0.3.18.drv
  /nix/store/8x54rycpzpn86z3bplay6c2psns535ys-aeson-1.3.1.1.drv
  /nix/store/hjny885wgq3pw94qm6nqmy2yzl2aamlm-constraints-0.10.1.drv
  /nix/store/p7mirlzq2nqmv2x54x2kmg44yprjcifv-lifted-async-0.10.0.2.drv
  /nix/store/yb9msykcc4m6ykz1gvflxcsjcv7vz40x-shelly-1.8.1.drv
  /nix/store/9ablhfaxpg67i4drqb1y1fxnxdwls8b2-fsnotify-0.3.0.1.drv
  /nix/store/ba5j5fcx71ww11qw3386zrdv7818qkp0-css-text-0.1.3.0.drv
  /nix/store/rkk94f8yp8ipnarwlfd9drjp5kh16ap6-xss-sanitize-0.3.6.drv
  /nix/store/9zhcp1114xmqbp739in6dr7wzz9vs5jg-cheapskate-0.1.1.drv
  /nix/store/jq3n13vxr8haq66kijcc6ixdwfffwayf-idris-1.3.0.drv
  /nix/store/8b8vsdm0vkkypq0a3hld8adzwb7wpzfc-idris-1.3.0.drv
  /nix/store/706zicp8la9a0r88phxy57mhfx5670bp-idris-1.3.0.drv
  /nix/store/i15h4fwcrpj0vx6v8gl4zfcfs3vdai83-prelude-1.3.0.drv
  /nix/store/aaik4w318lfn24zzb40r3wslfy91h1xf-idris-1.3.0.drv
  /nix/store/sbyp25nhqqmbpqg0pl68inh5sba9ldhq-base-1.3.0.drv
  /nix/store/gyqfy229m0r4r2yzwa0k6wpmqgyhfmh8-idris-1.3.0.drv
  /nix/store/ri4rzay320nh9kw3g29rnvhqm8dky71v-test-pkg-dev.drv
building '/nix/store/2cnlmkxrww8ny7rcc4dpn0dfjccwnz5r-vector-binary-instances-0.2.4.drv'...
building '/nix/store/0cica7ng0h86qaxb3adfwj1dcz5543z1-zip-archive-0.3.3.drv'...
building '/nix/store/j1fl8gia0lapgfa4dii6m3rjdzhnapfd-scientific-0.3.6.2.drv'...
building '/nix/store/4arm6nw1fyi9ir6xz5dxr9bzjhzaxhvm-uuid-types-1.0.3.drv'...
building '/nix/store/hjny885wgq3pw94qm6nqmy2yzl2aamlm-constraints-0.10.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3.
setupCompilerEnvironmentPhase
Build with /nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3.
setupCompilerEnvironmentPhase
Build with /nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3.
setupCompilerEnvironmentPhase
Build with /nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3.
ignoring (possibly broken) abi-depends field for packages
ignoring (possibly broken) abi-depends field for packages
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/wxg7prsh32pz2i2ccsr56p4ad8fdvz2q-zip-archive-0.3.3.tar.gz
source root is zip-archive-0.3.3
ignoring (possibly broken) abi-depends field for packages
ignoring (possibly broken) abi-depends field for packages
setting SOURCE_DATE_EPOCH to timestamp 1529956275 of file zip-archive-0.3.3/zip-archive.cabal
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-zip-archive-0.3.3.drv-3/setup-package.conf.d -j1 -threaded
setupCompilerEnvironmentPhase
Build with /nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3.
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/d7k5z6f89nj1lyh5684bx8jghrfh9bhi-vector-binary-instances-0.2.4.tar.gz
source root is vector-binary-instances-0.2.4
ignoring (possibly broken) abi-depends field for packages
unpacking sources
setting SOURCE_DATE_EPOCH to timestamp 1517177927 of file vector-binary-instances-0.2.4/vector-binary-instances.cabal
unpacking source archive /nix/store/0pwr88mvi90y19wwglh92zn27p9haych-uuid-types-1.0.3.tar.gz
patching sources
source root is uuid-types-1.0.3
Replace Cabal file with edited version from http://hackage.haskell.org/package/vector-binary-instances-0.2.4/revision/1.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-vector-binary-instances-0.2.4.drv-5/setup-package.conf.d -j1 -threaded
setting SOURCE_DATE_EPOCH to timestamp 1459626467 of file uuid-types-1.0.3/uuid-types.cabal
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/uuid-types-1.0.3/revision/1.cabal.
Run jailbreak-cabal to lift version restrictions on build inputs.
ignoring (possibly broken) abi-depends field for packages
unpacking sources
ignoring (possibly broken) abi-depends field for packages
compileBuildDriverPhase
unpacking source archive /nix/store/nx2qzyfag8mx2jv3sc24rnz2hgv6wddb-constraints-0.10.1.tar.gz
setupCompileFlags: -package-db=/tmp/nix-build-uuid-types-1.0.3.drv-4/setup-package.conf.d -j1 -threaded
source root is constraints-0.10.1
setting SOURCE_DATE_EPOCH to timestamp 1530576910 of file constraints-0.10.1/tests/Spec.hs
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-zip-archive-0.3.3.drv-3/Main.o )
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-constraints-0.10.1.drv-4/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-vector-binary-instances-0.2.4.drv-5/Main.o )
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-uuid-types-1.0.3.drv-4/Main.o )
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-constraints-0.10.1.drv-4/Main.o )
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/i68fzfmixjfdjlsb8n39gwf0hh42xw4x-scientific-0.3.6.2.tar.gz
source root is scientific-0.3.6.2
setting SOURCE_DATE_EPOCH to timestamp 1525736306 of file scientific-0.3.6.2/test/test.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-scientific-0.3.6.2.drv-4/setup-package.conf.d -j1 -threaded
Linking Setup ...
Linking Setup ...
Linking Setup ...
Linking Setup ...
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-scientific-0.3.6.2.drv-4/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/3rcaq38rw9qnv3kj43qiq70vgh3mivkz-zip-archive-0.3.3 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/42clr3sskvgf3gjxw1cm3bilbmqdml8f-zip-archive-0.3.3-doc/share/doc/zip-archive-0.3.3 --with-gcc=gcc --package-db=/tmp/nix-build-zip-archive-0.3.3.drv-3/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/q8rg4mca5zqv98arpxd7164pqa72hf1n-ncurses-6.1/lib --extra-lib-dirs=/nix/store/hhzvw77vrmn5f506kfyb1yh1sdinkbwf-gmp-6.1.2/lib
configuring
configureFlags: --verbose --prefix=/nix/store/0628m76yxk6hg9cvj71p9clbcrvxyshr-vector-binary-instances-0.2.4 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/rz9512whbmmnjrjpr4jpk8xma8cfw7md-vector-binary-instances-0.2.4-doc/share/doc/vector-binary-instances-0.2.4 --with-gcc=gcc --package-db=/tmp/nix-build-vector-binary-instances-0.2.4.drv-5/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/q8rg4mca5zqv98arpxd7164pqa72hf1n-ncurses-6.1/lib --extra-lib-dirs=/nix/store/hhzvw77vrmn5f506kfyb1yh1sdinkbwf-gmp-6.1.2/lib
configuring
configureFlags: --verbose --prefix=/nix/store/rzb1bdcykmrmb28y1vvih25y8c8csmdb-constraints-0.10.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/64v99prg67b0r9n5lfcgdl1c62q37s6z-constraints-0.10.1-doc/share/doc/constraints-0.10.1 --with-gcc=gcc --package-db=/tmp/nix-build-constraints-0.10.1.drv-4/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/q8rg4mca5zqv98arpxd7164pqa72hf1n-ncurses-6.1/lib --extra-lib-dirs=/nix/store/hhzvw77vrmn5f506kfyb1yh1sdinkbwf-gmp-6.1.2/lib
configuring
configureFlags: --verbose --prefix=/nix/store/k7yk7n885ngd1nxr3g4cj7hj6pp3ch24-scientific-0.3.6.2 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/2ya93mn60aa1mc70aw75bcg529nxk3yc-scientific-0.3.6.2-doc/share/doc/scientific-0.3.6.2 --with-gcc=gcc --package-db=/tmp/nix-build-scientific-0.3.6.2.drv-4/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/q8rg4mca5zqv98arpxd7164pqa72hf1n-ncurses-6.1/lib --extra-lib-dirs=/nix/store/hhzvw77vrmn5f506kfyb1yh1sdinkbwf-gmp-6.1.2/lib
Using Parsec parser
Configuring zip-archive-0.3.3...
Flags chosen: executable=False
Dependency HUnit -any: using HUnit-1.6.0.0
Dependency array -any: using array-0.5.2.0
Dependency base >=4.2 && <5: using base-4.11.1.0
Dependency binary >=0.6: using binary-0.8.5.1
Dependency bytestring >=0.10.0: using bytestring-0.10.8.2
Dependency containers -any: using containers-0.5.11.0
Dependency digest >=0.0.0.1: using digest-0.0.1.2
Dependency directory >=1.3: using directory-1.3.1.5
Dependency filepath -any: using filepath-1.4.2
Dependency mtl -any: using mtl-2.2.2
Dependency pretty -any: using pretty-1.1.3.6
Dependency process -any: using process-1.6.3.0
Dependency temporary -any: using temporary-1.3
Dependency text >=0.11: using text-1.2.3.0
Dependency time -any: using time-1.8.0.2
Dependency unix -any: using unix-2.7.2.2
Dependency zip-archive -any: using zip-archive-0.3.3
Dependency zlib -any: using zlib-0.6.2
Using Parsec parser
Configuring vector-binary-instances-0.2.4...
Dependency base >3 && <4.12: using base-4.11.1.0
Dependency binary >=0.5 && <0.10: using binary-0.8.5.1
Dependency tasty -any: using tasty-1.1.0.2
Dependency tasty-quickcheck -any: using tasty-quickcheck-0.10
Dependency vector >=0.6 && <0.13: using vector-0.12.0.1
Dependency vector-binary-instances -any: using vector-binary-instances-0.2.4
configuring
configureFlags: --verbose --prefix=/nix/store/ybk1ca9vsvk3d570ms2jdqz5y9x108v3-uuid-types-1.0.3 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/d56hapq15ww9kxv0lzaysn6df3gpprr6-uuid-types-1.0.3-doc/share/doc/uuid-types-1.0.3 --with-gcc=gcc --package-db=/tmp/nix-build-uuid-types-1.0.3.drv-4/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/q8rg4mca5zqv98arpxd7164pqa72hf1n-ncurses-6.1/lib --extra-lib-dirs=/nix/store/hhzvw77vrmn5f506kfyb1yh1sdinkbwf-gmp-6.1.2/lib
Using Parsec parser
Configuring constraints-0.10.1...
Dependency base >=4.7 && <5: using base-4.11.1.0
Dependency binary >=0.7.1 && <0.9: using binary-0.8.5.1
Dependency constraints -any: using constraints-0.10.1
Dependency deepseq >=1.3 && <1.5: using deepseq-1.4.3.0
Dependency ghc-prim -any: using ghc-prim-0.5.2.0
Dependency hashable ==1.2.*: using hashable-1.2.7.0
Dependency hspec >=2: using hspec-2.5.4
Dependency mtl >=2.1.2 && <2.3: using mtl-2.2.2
Dependency semigroups >=0.17 && <0.19: using semigroups-0.18.5
Dependency transformers >=0.3.0.0 && <0.6: using transformers-0.5.5.0
Dependency transformers-compat >=0.5 && <1: using transformers-compat-0.6.2
Source component graph:
    component lib
    component test:test-zip-archive dependency lib
Configured component graph:
    component zip-archive-0.3.3-9ixcroEYSp65XvbCk1sFA8
        include base-4.11.1.0
        include pretty-1.1.3.6
        include containers-0.5.11.0
        include binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc
        include zlib-0.6.2-FP80mWgJNoyCiVcPtw6kKj
        include filepath-1.4.2
        include bytestring-0.10.8.2
        include array-0.5.2.0
        include mtl-2.2.2
        include text-1.2.3.0
        include digest-0.0.1.2-C5kBohTSWYtpI4g1Fetvh
        include directory-1.3.1.5
        include time-1.8.0.2
        include unix-2.7.2.2
    component zip-archive-0.3.3-7LiphtZeRin2U32uTTsqhh-test-zip-archive
        include base-4.11.1.0
        include directory-1.3.1.5
        include bytestring-0.10.8.2
        include process-1.6.3.0
        include time-1.8.0.2
        include HUnit-1.6.0.0-4eSvtfBsglEEqEbga3oZZx
        include zip-archive-0.3.3-9ixcroEYSp65XvbCk1sFA8
        include temporary-1.3-C3BAsiLkO19EotXbRGlIba
        include filepath-1.4.2
        include unix-2.7.2.2
Linked component graph:
    unit zip-archive-0.3.3-9ixcroEYSp65XvbCk1sFA8
        include base-4.11.1.0
        include pretty-1.1.3.6
        include containers-0.5.11.0
        include binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc
        include zlib-0.6.2-FP80mWgJNoyCiVcPtw6kKj
        include filepath-1.4.2
        include bytestring-0.10.8.2
        include array-0.5.2.0
        include mtl-2.2.2
        include text-1.2.3.0
        include digest-0.0.1.2-C5kBohTSWYtpI4g1Fetvh
        include directory-1.3.1.5
        include time-1.8.0.2
        include unix-2.7.2.2
        Codec.Archive.Zip=zip-archive-0.3.3-9ixcroEYSp65XvbCk1sFA8:Codec.Archive.Zip
    unit zip-archive-0.3.3-7LiphtZeRin2U32uTTsqhh-test-zip-archive
        include base-4.11.1.0
        include directory-1.3.1.5
        include bytestring-0.10.8.2
        include process-1.6.3.0
        include time-1.8.0.2
        include HUnit-1.6.0.0-4eSvtfBsglEEqEbga3oZZx
        include zip-archive-0.3.3-9ixcroEYSp65XvbCk1sFA8
        include temporary-1.3-C3BAsiLkO19EotXbRGlIba
        include filepath-1.4.2
        include unix-2.7.2.2
Ready component graph:
    definite zip-archive-0.3.3-9ixcroEYSp65XvbCk1sFA8
        depends base-4.11.1.0
        depends pretty-1.1.3.6
        depends containers-0.5.11.0
        depends binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc
        depends zlib-0.6.2-FP80mWgJNoyCiVcPtw6kKj
        depends filepath-1.4.2
        depends bytestring-0.10.8.2
        depends array-0.5.2.0
        depends mtl-2.2.2
        depends text-1.2.3.0
        depends digest-0.0.1.2-C5kBohTSWYtpI4g1Fetvh
        depends directory-1.3.1.5
        depends time-1.8.0.2
        depends unix-2.7.2.2
    definite zip-archive-0.3.3-7LiphtZeRin2U32uTTsqhh-test-zip-archive
        depends base-4.11.1.0
        depends directory-1.3.1.5
        depends bytestring-0.10.8.2
        depends process-1.6.3.0
        depends time-1.8.0.2
        depends HUnit-1.6.0.0-4eSvtfBsglEEqEbga3oZZx
        depends zip-archive-0.3.3-9ixcroEYSp65XvbCk1sFA8
        depends temporary-1.3-C3BAsiLkO19EotXbRGlIba
        depends filepath-1.4.2
        depends unix-2.7.2.2
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package text (text-1.2.3.0) requires binary-0.8.5.1
      package zip-archive (zip-archive-0.3.3) requires binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc
Using Cabal-2.2.0.1 compiled by ghc-8.4
Using compiler: ghc-8.4.3
Using install prefix:
/nix/store/3rcaq38rw9qnv3kj43qiq70vgh3mivkz-zip-archive-0.3.3
Executables installed in:
/nix/store/3rcaq38rw9qnv3kj43qiq70vgh3mivkz-zip-archive-0.3.3/bin
Libraries installed in:
/nix/store/3rcaq38rw9qnv3kj43qiq70vgh3mivkz-zip-archive-0.3.3/lib/ghc-8.4.3/zip-archive-0.3.3
Dynamic Libraries installed in:
/nix/store/3rcaq38rw9qnv3kj43qiq70vgh3mivkz-zip-archive-0.3.3/lib/ghc-8.4.3/x86_64-linux-ghc-8.4.3
Private executables installed in:
/nix/store/3rcaq38rw9qnv3kj43qiq70vgh3mivkz-zip-archive-0.3.3/libexec/x86_64-linux-ghc-8.4.3/zip-archive-0.3.3
Data files installed in:
/nix/store/3rcaq38rw9qnv3kj43qiq70vgh3mivkz-zip-archive-0.3.3/share/x86_64-linux-ghc-8.4.3/zip-archive-0.3.3
Documentation installed in:
/nix/store/42clr3sskvgf3gjxw1cm3bilbmqdml8f-zip-archive-0.3.3-doc/share/doc/zip-archive-0.3.3
Configuration files installed in:
/nix/store/3rcaq38rw9qnv3kj43qiq70vgh3mivkz-zip-archive-0.3.3/etc
No alex found
Using ar found on system at:
/nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 7.3.0 given by user at:
/nix/store/yz6kinf4ia19r1c14yirl6x4ciwgzk67-gcc-wrapper-7.3.0/bin/gcc
Using ghc version 8.4.3 found on system at:
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3/bin/ghc
Using ghc-pkg version 8.4.3 found on system at:
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.20.0 found on system at:
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3/bin/hpc
Using hsc2hs version 0.68.3 found on system at:
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/1rfzkw7wcgnkz82n2hd1cyg0lv6z48is-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/4llb9qyny8b6221clwk4a75igfc1bwbl-binutils-wrapper-2.30/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using runghc version 8.4.3 found on system at:
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3/bin/runghc
Using strip version 2.30 found on system at:
/nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
Using tar found on system at:
/nix/store/wpdkxjpwj0yihaixbmamdlzrpw5vn944-gnutar-1.30/bin/tar
No uhc found
Using unzip found on system at:
/nix/store/fcxqpnf3abfgaq5cjlhvk8n3wk3s1zcl-unzip-6.0/bin/unzip
*** abort because of serious configure-time warning from Cabal
Source component graph:
    component lib
    component test:tests dependency lib
Configured component graph:
    component vector-binary-instances-0.2.4-GHgKbWFM5rxEwEOnORr9pX
        include base-4.11.1.0
        include vector-0.12.0.1-4awQG9XUvVEBfJgKGHBhOb
        include binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc
    component vector-binary-instances-0.2.4-4gkYzpszxNSA0leF4gfmfw-tests
        include base-4.11.1.0
        include vector-binary-instances-0.2.4-GHgKbWFM5rxEwEOnORr9pX
        include vector-0.12.0.1-4awQG9XUvVEBfJgKGHBhOb
        include binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc
        include tasty-1.1.0.2-8mo9uIOa8OH9MtCXpqkkQO
        include tasty-quickcheck-0.10-Gk1Dh436UC8AgIbPcss4Wd
Linked component graph:
    unit vector-binary-instances-0.2.4-GHgKbWFM5rxEwEOnORr9pX
        include base-4.11.1.0
        include vector-0.12.0.1-4awQG9XUvVEBfJgKGHBhOb
        include binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc
        Data.Vector.Binary=vector-binary-instances-0.2.4-GHgKbWFM5rxEwEOnORr9pX:Data.Vector.Binary
    unit vector-binary-instances-0.2.4-4gkYzpszxNSA0leF4gfmfw-tests
        include base-4.11.1.0
        include vector-binary-instances-0.2.4-GHgKbWFM5rxEwEOnORr9pX
        include vector-0.12.0.1-4awQG9XUvVEBfJgKGHBhOb
        include binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc
        include tasty-1.1.0.2-8mo9uIOa8OH9MtCXpqkkQO
        include tasty-quickcheck-0.10-Gk1Dh436UC8AgIbPcss4Wd
Ready component graph:
    definite vector-binary-instances-0.2.4-GHgKbWFM5rxEwEOnORr9pX
        depends base-4.11.1.0
        depends vector-0.12.0.1-4awQG9XUvVEBfJgKGHBhOb
        depends binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc
    definite vector-binary-instances-0.2.4-4gkYzpszxNSA0leF4gfmfw-tests
        depends base-4.11.1.0
        depends vector-binary-instances-0.2.4-GHgKbWFM5rxEwEOnORr9pX
        depends vector-0.12.0.1-4awQG9XUvVEBfJgKGHBhOb
        depends binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc
        depends tasty-1.1.0.2-8mo9uIOa8OH9MtCXpqkkQO
        depends tasty-quickcheck-0.10-Gk1Dh436UC8AgIbPcss4Wd
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package text (text-1.2.3.0) requires binary-0.8.5.1
      package vector-binary-instances (vector-binary-instances-0.2.4) requires binary-0.8.5.1-J1oTqOZ6cfj7Duv8BXo2tc
Using Cabal-2.2.0.1 compiled by ghc-8.4
Using compiler: ghc-8.4.3
Using install prefix:
/nix/store/0628m76yxk6hg9cvj71p9clbcrvxyshr-vector-binary-instances-0.2.4
Executables installed in:
/nix/store/0628m76yxk6hg9cvj71p9clbcrvxyshr-vector-binary-instances-0.2.4/bin
Libraries installed in:
/nix/store/0628m76yxk6hg9cvj71p9clbcrvxyshr-vector-binary-instances-0.2.4/lib/ghc-8.4.3/vector-binary-instances-0.2.4
Dynamic Libraries installed in:
/nix/store/0628m76yxk6hg9cvj71p9clbcrvxyshr-vector-binary-instances-0.2.4/lib/ghc-8.4.3/x86_64-linux-ghc-8.4.3
Private executables installed in:
/nix/store/0628m76yxk6hg9cvj71p9clbcrvxyshr-vector-binary-instances-0.2.4/libexec/x86_64-linux-ghc-8.4.3/vector-binary-instances-0.2.4
Data files installed in:
/nix/store/0628m76yxk6hg9cvj71p9clbcrvxyshr-vector-binary-instances-0.2.4/share/x86_64-linux-ghc-8.4.3/vector-binary-instances-0.2.4
Documentation installed in:
/nix/store/rz9512whbmmnjrjpr4jpk8xma8cfw7md-vector-binary-instances-0.2.4-doc/share/doc/vector-binary-instances-0.2.4
Configuration files installed in:
/nix/store/0628m76yxk6hg9cvj71p9clbcrvxyshr-vector-binary-instances-0.2.4/etc
No alex found
Using ar found on system at:
/nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 7.3.0 given by user at:
/nix/store/yz6kinf4ia19r1c14yirl6x4ciwgzk67-gcc-wrapper-7.3.0/bin/gcc
Using ghc version 8.4.3 found on system at:
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3/bin/ghc
Using ghc-pkg version 8.4.3 found on system at:
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.20.0 found on system at:
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3/bin/hpc
Using hsc2hs version 0.68.3 found on system at:
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/1rfzkw7wcgnkz82n2hd1cyg0lv6z48is-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/4llb9qyny8b6221clwk4a75igfc1bwbl-binutils-wrapper-2.30/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using runghc version 8.4.3 found on system at:
/nix/store/v2qr71m53qpcgjkbc84iggr72f0zivhw-ghc-8.4.3/bin/runghc
Using strip version 2.30 found on system at:
/nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
Using tar found on system at:
/nix/store/wpdkxjpwj0yihaixbmamdlzrpw5vn944-gnutar-1.30/bin/tar
No uhc found
builder for '/nix/store/0cica7ng0h86qaxb3adfwj1dcz5543z1-zip-archive-0.3.3.drv' failed with exit code 1
cannot build derivation '/nix/store/jq3n13vxr8haq66kijcc6ixdwfffwayf-idris-1.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8b8vsdm0vkkypq0a3hld8adzwb7wpzfc-idris-1.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/706zicp8la9a0r88phxy57mhfx5670bp-idris-1.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aaik4w318lfn24zzb40r3wslfy91h1xf-idris-1.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gyqfy229m0r4r2yzwa0k6wpmqgyhfmh8-idris-1.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ri4rzay320nh9kw3g29rnvhqm8dky71v-test-pkg-dev.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ri4rzay320nh9kw3g29rnvhqm8dky71v-test-pkg-dev.drv' failed
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.git.08d245e (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132865.411cc559c05, nixos-unstable-18.09pre143771.a8c71037e04, nixpkgs-unstable-18.09pre145913.9bbb84f622e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43493
