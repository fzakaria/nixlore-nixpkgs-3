From: "margaretjoanmiller" <margaretjoanmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elmPackages.elm 0.18.0 fails to build
Date: Sat, 18 Feb 2017 05:47:47 +0000
Message-ID: <22932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22932
X-GitHub-Login: margaretjoanmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
elmPackages.elm fails to build (appears to fail on elm-format):
```bash
building path(s) ‘/nix/store/zyyf8rf0irzqp26admpikzgh522yqx3d-elm-format-0.5.2’
building path(s) ‘/nix/store/six16b6fa1si6mqrkzbr85jnhiafpw96-language-ecmascript-0.17.1.0’
building path(s) ‘/nix/store/ns31zm2w7cnrxvpf6bznl9lsklz4bc41-websockets-0.10.0.0’
building path(s) ‘/nix/store/vhcb8jjjjdkxr5l5f70da6sw8hd0ys1v-cryptonite-0.21’
setupCompilerEnvironmentPhase
Build with /nix/store/w5kpgswqs8xz9abrvpkidgi671wa4562-ghc-8.0.1.
unpacking sources
setupCompilerEnvironmentPhase
Build with /nix/store/w5kpgswqs8xz9abrvpkidgi671wa4562-ghc-8.0.1.
unpacking source archive /nix/store/drvi19inx5r19j7xqc6n5smk6q4klzc3-cryptonite-0.21.tar.gz
setupCompilerEnvironmentPhase
Build with /nix/store/w5kpgswqs8xz9abrvpkidgi671wa4562-ghc-8.0.1.
source root is cryptonite-0.21
setting SOURCE_DATE_EPOCH to timestamp 1481970743 of file cryptonite-0.21/cryptonite.cabal
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-cryptonite-0.21.drv-0/package.conf.d -j1 -threaded
setupCompilerEnvironmentPhase
Build with /nix/store/w5kpgswqs8xz9abrvpkidgi671wa4562-ghc-8.0.1.
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-cryptonite-0.21.drv-0/Main.o )
unpacking sources
unpacking source archive /nix/store/4sxh3pkn8dfh5mhknvmj0yhgfm0z4bpa-websockets-0.10.0.0.tar.gz
source root is websockets-0.10.0.0
setting SOURCE_DATE_EPOCH to timestamp 1480415248 of file websockets-0.10.0.0/websockets.cabal
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-websockets-0.10.0.0.drv-0/package.conf.d -j1 -threaded
unpacking sources
unpacking source archive /nix/store/xpb3cnk13n943zqvwykvrna71wz30a08-language-ecmascript-0.17.1.0.tar.gz
Linking Setup ...
source root is language-ecmascript-0.17.1.0
setting SOURCE_DATE_EPOCH to timestamp 1456686134 of file language-ecmascript-0.17.1.0/LICENSE
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/language-ecmascript-0.17.1.0/revision/2.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-language-ecmascript-0.17.1.0.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-websockets-0.10.0.0.drv-0/Main.o )
unpacking sources
unpacking source archive /nix/store/pkp227xrzd836d32w85jry24l7xqi4z8-elm-format-e452ed9
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-language-ecmascript-0.17.1.0.drv-0/Main.o )
source root is elm-format-e452ed9
patching sources
Run jailbreak-cabal to lift version restrictions on build inputs.
Linking Setup ...
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-elm-format-0.5.2.drv-0/package.conf.d -j1 -threaded
Linking Setup ...
[1 of 1] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /tmp/nix-build-elm-format-0.5.2.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/vhcb8jjjjdkxr5l5f70da6sw8hd0ys1v-cryptonite-0.21 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-cryptonite-0.21.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/vhcb8jjjjdkxr5l5f70da6sw8hd0ys1v-cryptonite-0.21/lib/ghc-8.0.1/cryptonite-0.21 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests
configuring
configureFlags: --verbose --prefix=/nix/store/ns31zm2w7cnrxvpf6bznl9lsklz4bc41-websockets-0.10.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-websockets-0.10.0.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/ns31zm2w7cnrxvpf6bznl9lsklz4bc41-websockets-0.10.0.0/lib/ghc-8.0.1/websockets-0.10.0.0 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests
configuring
configureFlags: --verbose --prefix=/nix/store/six16b6fa1si6mqrkzbr85jnhiafpw96-language-ecmascript-0.17.1.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-language-ecmascript-0.17.1.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/six16b6fa1si6mqrkzbr85jnhiafpw96-language-ecmascript-0.17.1.0/lib/ghc-8.0.1/language-ecmascript-0.17.1.0 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
configuring
configureFlags: --verbose --prefix=/nix/store/zyyf8rf0irzqp26admpikzgh522yqx3d-elm-format-0.5.2 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-elm-format-0.5.2.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/zyyf8rf0irzqp26admpikzgh522yqx3d-elm-format-0.5.2/lib/ghc-8.0.1/elm-format-0.5.2 --ghc-option=-j1 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring cryptonite-0.21...
Flags chosen: check_alignment=False, old_toolchain_inliner=False,
support_deepseq=True, integer-gmp=True, support_blake2_sse=False,
support_pclmuldq=False, support_rdrand=True, support_aesni=True
Dependency base >=4.3 && <5: using base-4.9.0.0
Dependency bytestring -any: using bytestring-0.10.8.1
Dependency deepseq -any: using deepseq-1.4.2.0
Dependency ghc-prim -any: using ghc-prim-0.5.0.0
Dependency integer-gmp -any: using integer-gmp-1.0.0.1
Dependency memory >=0.8: using memory-0.14.1
Configuring websockets-0.10.0.0...
Flags chosen: example=False
Dependency SHA >=1.5 && <1.7: using SHA-1.6.4.2
Dependency attoparsec >=0.10 && <0.14: using attoparsec-0.13.1.0
Dependency base >=4.4 && <5: using base-4.9.0.0
Dependency base64-bytestring >=0.1 && <1.1: using base64-bytestring-1.0.0.1
Dependency binary >=0.5 && <0.9: using binary-0.8.3.0
Dependency blaze-builder >=0.3 && <0.5: using blaze-builder-0.4.0.2
Dependency bytestring >=0.9 && <0.11: using bytestring-0.10.8.1
Dependency case-insensitive >=0.3 && <1.3: using case-insensitive-1.2.0.7
Dependency containers >=0.3 && <0.6: using containers-0.5.7.1
Dependency entropy >=0.2.1 && <0.4: using entropy-0.3.7
Dependency network >=2.3 && <2.7: using network-2.6.3.1
Dependency random >=1.0 && <1.2: using random-1.1
Dependency text >=0.10 && <1.3: using text-1.2.2.1
Configuring language-ecmascript-0.17.1.0...
Setup: Encountered missing dependencies:
HUnit >=1.2 && <1.5
builder for ‘/nix/store/rvyibcjac3nvnba5lcsmnfhq0rigyx4x-language-ecmascript-0.17.1.0.drv’ failed with exit code 1
building path(s) ‘/nix/store/pyvk25mbsniz80ykac4fn4cn12n07js3-asn1-types-0.3.2’
cannot build derivation ‘/nix/store/a9vyzq1lff5vnlv7j1czjrh3zc7dp8bc-elm-compiler-0.18.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/jk3j61v4acrfkxv387iffg5kvhrp5cj3-quickcheck-instances-0.3.12’
building path(s) ‘/nix/store/m2xarsjly3jiy0py7zf2z3kiv9bpmsvl-zlib-bindings-0.1.1.5’
cannot build derivation ‘/nix/store/wjlf4p4zfnbqrffw0iwnm9jrif6khpdb-elm-0.18.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wjlf4p4zfnbqrffw0iwnm9jrif6khpdb-elm-0.18.0.drv’ failed
```
### Steps to reproduce

1. `nix-env -iA elmPackages.elm`
2. Build fails

## Technical details

* System: NixOS: 17.03pre101267.a9584c9 (Gorilla)
* Nix version: 1.11.6
* Nixpkgs version: 17.03pre101267.a9584c9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22932
