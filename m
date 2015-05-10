From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inconistent Haskell Binaries
Date: Sun, 10 May 2015 17:06:23 +0000
Message-ID: <7792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7792
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the latest nixos-unstable (`15.05pre61966.75ebc3c (Dingo)`)
Trying `nix-env -iA nixos.pkgs.haskellngPackages.idris`
Getting
```
installing ‘haskell-idris-0.9.17.1’
these derivations will be built:
  /nix/store/brd7m3c8dy3803cdxp61n2x6g64ylxzz-haskell-idris-0.9.17.1.drv
building path(s) ‘/nix/store/fi6xncgmy756v3w39p22zq661jxi8zag-haskell-idris-0.9.17.1’
setupCompilerEnvironmentPhase
Build with /nix/store/x6vp7154r4m8hc7fhgngakkbg8y8pqnm-ghc-7.10.1.
unpacking sources
unpacking source archive /nix/store/gmhl8ya5c73ml4gfixz4v58fxxgpzird-idris-0.9.17.1.tar.gz
source root is idris-0.9.17.1
patching sources
Run jailbreak-cabal to lift version restrictions on build inputs.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-idris-0.9.17.1.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-idris-0.9.17.1.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/fi6xncgmy756v3w39p22zq661jxi8zag-haskell-idris-0.9.17.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-haskell-idris-0.9.17.1.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/fi6xncgmy756v3w39p22zq661jxi8zag-haskell-idris-0.9.17.1/lib/ghc-7.10.1/idris-0.9.17.1 --ghc-option=-j1 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests -fffi -fgmp --extra-include-dirs=/nix/store/4cnb5zg0xziq80s9pqz3z1r9vvnj65ia-boehm-gc-7.2f/include --extra-lib-dirs=/nix/store/4cnb5zg0xziq80s9pqz3z1r9vvnj65ia-boehm-gc-7.2f/lib --extra-include-dirs=/nix/store/fjkshii315nzy8bh74wv0x51di09iadj-gmp-5.1.3/include --extra-lib-dirs=/nix/store/fjkshii315nzy8bh74wv0x51di09iadj-gmp-5.1.3/lib
Configuring idris-0.9.17.1...
Flags chosen: execonly=False, ci=False, freestanding=False, release=True,
curses=False, gmp=True, ffi=True
Dependency annotated-wl-pprint -any: using annotated-wl-pprint-0.6.0
Dependency ansi-terminal -any: using ansi-terminal-0.6.2.1
Dependency ansi-wl-pprint -any: using ansi-wl-pprint-0.6.7.2
Dependency base -any: using base-4.8.0.0
Dependency base64-bytestring -any: using base64-bytestring-1.0.0.1
Dependency binary -any: using binary-0.7.3.0
Dependency blaze-html -any: using blaze-html-0.7.1.0
Dependency blaze-markup -any: using blaze-markup-0.6.3.0
Dependency bytestring -any: using bytestring-0.10.6.0
Dependency cheapskate -any: using cheapskate-0.1.0.3
Dependency containers -any: using containers-0.5.6.2
Dependency deepseq -any: using deepseq-1.4.1.1
Dependency directory -any: using directory-1.2.2.0
Dependency filepath -any: using filepath-1.4.0.0
Dependency fingertree -any: using fingertree-0.1.0.2
Dependency haskeline -any: using haskeline-0.7.2.1
Dependency idris -any: using idris-0.9.17.1
Dependency lens -any: using lens-4.9.1
Dependency libffi <0.2: using libffi-0.1
Dependency mtl -any: using mtl-2.2.1
Dependency network -any: using network-2.6.1.0
Dependency optparse-applicative -any: using optparse-applicative-0.11.0.2
Dependency parsers -any: using parsers-0.12.1.1
Dependency pretty -any: using pretty-1.1.2.0
Dependency process -any: using process-1.2.3.0
Dependency safe -any: using safe-0.3.8
Dependency split -any: using split-0.2.2
Dependency text -any: using text-1.2.0.4
Dependency time -any: using time-1.5.0.1
Dependency transformers -any: using transformers-0.4.2.0
Dependency transformers-compat -any: using transformers-compat-0.4.0.4
Dependency trifecta -any: using trifecta-1.5.1.3
Dependency uniplate -any: using uniplate-1.6.12
Dependency unix <2.8: using unix-2.7.1.0
Dependency unordered-containers -any: using unordered-containers-0.2.5.1
Dependency utf8-string -any: using utf8-string-0.3.8
Dependency vector -any: using vector-0.10.12.3
Dependency vector-binary-instances -any: using vector-binary-instances-0.2.1.0
Dependency xml -any: using xml-1.3.14
Dependency zlib -any: using zlib-0.5.4.2
Setup: The following installed packages are broken because other packages they
depend on are missing. These broken packages must be rebuilt before they can
be used.
package blaze-html-0.7.1.0 is broken due to missing package
text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91
package blaze-markup-0.6.3.0 is broken due to missing package
text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91
package charset-0.3.7.1 is broken due to missing package
semigroups-0.16.2.2-9e371001c95378abb50aaaa29107f7f8
package cheapskate-0.1.0.3 is broken due to missing package
text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91
package css-text-0.1.2.1 is broken due to missing package
attoparsec-0.12.1.6-2dceb091855fa2d2aff2ca4101afc493,
text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91
package keys-3.10.1 is broken due to missing package
comonad-4.2.5-7eef189f60ef3ade00c34373cbc94c20,
free-4.11-d4d8f661de2b62a913b6aa8952ccaf4f,
semigroupoids-4.3-7d27766d0e4e2d3668a87a193a1b7711,
semigroups-0.16.2.2-9e371001c95378abb50aaaa29107f7f8
package parsers-0.12.1.1 is broken due to missing package
attoparsec-0.12.1.6-2dceb091855fa2d2aff2ca4101afc493,
text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91
package pointed-4.2 is broken due to missing package
comonad-4.2.5-7eef189f60ef3ade00c34373cbc94c20,
kan-extensions-4.2.1-cfecbba103d74d41abe43728892ba932,
semigroupoids-4.3-7d27766d0e4e2d3668a87a193a1b7711,
semigroups-0.16.2.2-9e371001c95378abb50aaaa29107f7f8
package reducers-3.10.3.1 is broken due to missing package
comonad-4.2.5-7eef189f60ef3ade00c34373cbc94c20,
semigroupoids-4.3-7d27766d0e4e2d3668a87a193a1b7711,
semigroups-0.16.2.2-9e371001c95378abb50aaaa29107f7f8,
text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91
package tagsoup-0.13.3 is broken due to missing package
text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91
package trifecta-1.5.1.3 is broken due to missing package
comonad-4.2.5-7eef189f60ef3ade00c34373cbc94c20,
lens-4.9.1-86f47912bc0540e77144b84a216cfee5,
semigroups-0.16.2.2-9e371001c95378abb50aaaa29107f7f8
package xml-1.3.14 is broken due to missing package
text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91
package xss-sanitize-0.3.5.5 is broken due to missing package
attoparsec-0.12.1.6-2dceb091855fa2d2aff2ca4101afc493,
text-1.2.0.4-98506efb1b9ada233bb5c2b2db516d91
builder for ‘/nix/store/brd7m3c8dy3803cdxp61n2x6g64ylxzz-haskell-idris-0.9.17.1.drv’ failed with exit code 1
error: build of ‘/nix/store/brd7m3c8dy3803cdxp61n2x6g64ylxzz-haskell-idris-0.9.17.1.drv’ failed
```
cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7792
