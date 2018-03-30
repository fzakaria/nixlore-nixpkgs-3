From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm packages and toolchain currently broken
Date: Fri, 30 Mar 2018 02:17:58 +0000
Message-ID: <38023.c377426601@nixpkgs.nixlore.dev>
In-Reply-To: <38023@nixpkgs.nixlore.dev>
References: <38023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38023#issuecomment-377426601
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected failure of `nix-build -A elmPackages.elm` down to:
```
$ git bisect visualize --graph --oneline --boundary
* 8fdba8ca99b (refs/bisect/bad) haskell-test-framework: disable test suite build
* 559832d6633 (refs/bisect/skip-559832d6633510ad60b0fb473e1a5066d0610446) isDarwin: make usage consistent
* 2d3138fc9ab (refs/bisect/skip-2d3138fc9ab94a5875537dff2bb50ae4d94050d7) tldr: remove unnecessary override
* 41409f63480 (refs/bisect/skip-41409f634801083d0d2609894ee9d11f95b8248c) haskell-src-exts: remove unnecessary overrides
* 80b209cf207 (refs/bisect/skip-80b209cf20719afebaaeddbae013dd71cb872014) http-conduit: remove unnecessary override
* a13ff71b214 (refs/bisect/skip-a13ff71b2148e39811003e34fe30e3338503c9ac) haskell-configuration-common: update a couple of comments
* 90696dcb6c0 (refs/bisect/skip-90696dcb6c05d1691664a1acffd86133fc25f7e4) cabal2nix: update hpack override
* b79f68ae7a8 (refs/bisect/skip-b79f68ae7a83d3aea2110c5b73057602ea2cda09) hackage-packages.nix: automatic Haskell package set update
o e4d49bcabc8 (HEAD, refs/bisect/good-e4d49bcabc8389c34d43f6d4f6bde4be3b5d6ba3) hackage2nix: keep old package versions around so that we can build git-annex
```
The skipped commits, starting at b79f68ae7a8, all fail with:
```
Setup: Encountered missing dependencies:
QuickCheck >=2.3 && <2.10
builder for '/nix/store/144sl1hxf3baz6r220prg6nrw49f6nsn-test-framework-0.8.2.0.drv' failed with exit code 1
cannot build derivation '/nix/store/zq28s2civ1314n4zwlw7gjnb7bf6g8hd-SHA-1.6.4.2.drv': 1 dependencies couldn't be built
```
The bad commits, starting at 8fdba8ca99b, fail building `concurrent-output` (and usually one or two others), like so:
```
$ nix-build -A elmPackages.elm                                               
these derivations will be built:
  /nix/store/y2gx5i6iyavs7fzf993j04rnsx1apqy4-concurrent-output-1.10.5.drv
  /nix/store/n730sg92haadqr0yf43nr72npws9hbx1-hedgehog-0.5.3.drv
  /nix/store/1x8bk618dkqv8ya3x4hk7nn1zxxg36hs-either-5.drv
  /nix/store/744jjhhwabh994vrlzis08gwd9va023r-http-client-0.4.31.2.drv
  /nix/store/m63fkglrq8fg7n01s9w8djisra61dl48-http-client-tls-0.2.4.1.drv
  /nix/store/bdgxh738msv715ia6xmc1j1pc58gqzc1-elm-package-0.18.drv
  /nix/store/374mgagrmnkbpx2h09l0g1fv18lb7vjy-elm-make-0.18.drv
  /nix/store/230y6lz6y0dzbfrvwr7fdb4iwck7sm0d-elm-repl-0.18.drv
  /nix/store/7ypa5fd15b0ghkphrmlkyk3gjac8bdcd-elm-interface-to-json-0.1.0.0.drv
  /nix/store/f8pslywrnzkqyf0jmhv0fbpahl6pjrkm-elm-reactor-0.18.drv
  /nix/store/bwg9azi5m53jdddj57jpswlp2pc6c5wy-elm-0.18.0.drv
building '/nix/store/744jjhhwabh994vrlzis08gwd9va023r-http-client-0.4.31.2.drv'...
building '/nix/store/y2gx5i6iyavs7fzf993j04rnsx1apqy4-concurrent-output-1.10.5.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/rpqs3hr6y7pis9adlrqgqjg9pz8g6qhh-ghc-8.0.2.
setupCompilerEnvironmentPhase
Build with /nix/store/rpqs3hr6y7pis9adlrqgqjg9pz8g6qhh-ghc-8.0.2.
unpacking sources
unpacking source archive /nix/store/j1pvdaghclvkcr5bkc0r647pn7r3wrrh-concurrent-output-1.10.5.tar.gz
source root is concurrent-output-1.10.5
setting SOURCE_DATE_EPOCH to timestamp 1520956269 of file concurrent-output-1.10.5/Utility/Monad.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/package.conf.d -j1 -threaded
unpacking sources
unpacking source archive /nix/store/b0gmd9bcfzb2lx1r0f3gq2xny9gm0wg1-http-client-0.4.31.2.tar.gz
source root is http-client-0.4.31.2
setting SOURCE_DATE_EPOCH to timestamp 1479883358 of file http-client-0.4.31.2/test/Spec.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/5cv51sjzw1s6lyq67bvcyrczlhh7a2xx-http-client-0.4.31.2 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/5ysw8z4hsba2k19byx4a2bg40ibnciwl-http-client-0.4.31.2-doc/share/doc --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --disable-executable-dynamic --disable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s8c50k081m5xdc2lxz0dwimsnm74rlnb-ncurses-6.1/lib --extra-lib-dirs=/nix/store/7fd1hqfrw1w0csfiv3sic09dhcszgbcc-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/s8c50k081m5xdc2lxz0dwimsnm74rlnb-ncurses-6.1/lib
configuring
configureFlags: --verbose --prefix=/nix/store/ysyhaznf6rk7541qnpv5b2b8k61pzmyi-concurrent-output-1.10.5 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/1rfmpby0xqn0qknaxbsjn42hvw6lmq87-concurrent-output-1.10.5-doc/share/doc --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s8c50k081m5xdc2lxz0dwimsnm74rlnb-ncurses-6.1/lib --extra-lib-dirs=/nix/store/7fd1hqfrw1w0csfiv3sic09dhcszgbcc-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/s8c50k081m5xdc2lxz0dwimsnm74rlnb-ncurses-6.1/lib
Configuring concurrent-output-1.10.5...
Setup: Encountered missing dependencies:
process >=1.6.0 && <1.7.0
Configuring http-client-0.4.31.2...
Setup: Encountered missing dependencies:
base64-bytestring ==1.0.*
builder for '/nix/store/y2gx5i6iyavs7fzf993j04rnsx1apqy4-concurrent-output-1.10.5.drv' failed with exit code 1
cannot build derivation '/nix/store/n730sg92haadqr0yf43nr72npws9hbx1-hedgehog-0.5.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1x8bk618dkqv8ya3x4hk7nn1zxxg36hs-either-5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7ypa5fd15b0ghkphrmlkyk3gjac8bdcd-elm-interface-to-json-0.1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bwg9azi5m53jdddj57jpswlp2pc6c5wy-elm-0.18.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bwg9azi5m53jdddj57jpswlp2pc6c5wy-elm-0.18.0.drv' failed
```
