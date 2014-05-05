From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Different haskell package versions cause cabal hell
Date: Mon, 05 May 2014 18:08:15 +0000
Message-ID: <2527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2527
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, there are mutliple versions of some haskell packages in nixpkgs. This causes cabal hell if you use two packages that depend on different versions of these libraries in the same project. Here is a simplified example: https://gist.github.com/bennofs/83ba218fda04b7e0dd09. 

Running `nix-build` in that project gives:

```
these derivations will be built:
  /nix/store/81cwcq0jvq0yd3h278hrzlc1qnhi8asn-haskell-test-ghc7.6.3-1-profiling.drv
building path(s) `/nix/store/syk9qwr4aqs11dmnz1ywlribvhdg24f1-haskell-test-ghc7.6.3-1-profiling'
building /nix/store/syk9qwr4aqs11dmnz1ywlribvhdg24f1-haskell-test-ghc7.6.3-1-profiling
unpacking sources
unpacking source archive /nix/store/0vwzdsn9qszmyh5kz6p8892p00nq7nm4-tests
source root is tests
patching sources
configuring
[1 of 1] Compiling Main             ( Setup.hs, Setup.o ) [Distribution.Simple changed]
Linking Setup ...
configure flags: --enable-split-objs --enable-library-profiling --disable-shared --enable-library-vanilla --disable-executable-dynamic --enable-tests 
Configuring test-1...
Warning: No 'build-type' specified. If you do not need a custom Setup.hs or
./configure script then use 'build-type: Simple'.
Dependency quickcheck-assertions -any: using quickcheck-assertions-0.1.1
Dependency tasty-quickcheck -any: using tasty-quickcheck-0.8.0.3
Warning: This package indirectly depends on multiple versions of the same
package. This is highly likely to cause a compile failure.
package quickcheck-assertions-0.1.1 requires QuickCheck-2.6
package tasty-quickcheck-0.8.0.3 requires QuickCheck-2.7.3
Using Cabal-1.16.0 compiled by ghc-7.6
Using compiler: ghc-7.6.3
Using install prefix:
/nix/store/syk9qwr4aqs11dmnz1ywlribvhdg24f1-haskell-test-ghc7.6.3-1-profiling
Binaries installed in:
/nix/store/syk9qwr4aqs11dmnz1ywlribvhdg24f1-haskell-test-ghc7.6.3-1-profiling/bin
Libraries installed in:
/nix/store/syk9qwr4aqs11dmnz1ywlribvhdg24f1-haskell-test-ghc7.6.3-1-profiling/lib/ghc-7.6.3/test-1
Private binaries installed in:
/nix/store/syk9qwr4aqs11dmnz1ywlribvhdg24f1-haskell-test-ghc7.6.3-1-profiling/libexec
Data files installed in:
/nix/store/syk9qwr4aqs11dmnz1ywlribvhdg24f1-haskell-test-ghc7.6.3-1-profiling/share/test-1
Documentation installed in:
/nix/store/syk9qwr4aqs11dmnz1ywlribvhdg24f1-haskell-test-ghc7.6.3-1-profiling/share/doc/test-1
No alex found
Using ar found on system at:
/nix/store/xjvdpqgn2kd4rg0k30z020kxylvlbpx0-binutils-2.23.1/bin/ar
No c2hs found
No cpphs found
No ffihugs found
Using gcc version 4.8.2 found on system at:
/nix/store/agf8fk4xj2aqr3jccfcypqsmvkz3smn8-gcc-wrapper-4.8.2/bin/gcc
Using ghc version 7.6.3 found on system at:
/nix/store/ivq9niswkfz8lk27y1inp6ahc1cklihj-ghc-7.6.3-wrapper/bin/ghc
Using ghc-pkg version 7.6.3 found on system at:
/nix/store/ivq9niswkfz8lk27y1inp6ahc1cklihj-ghc-7.6.3-wrapper/bin/ghc-pkg
No greencard found
Using haddock version 2.13.2 found on system at:
/nix/store/1jp3vsjcl8ydiy92lzyjclwr943vh5lx-ghc-7.6.3/bin/haddock
No happy found
No hmake found
Using hpc version 0.6 found on system at:
/nix/store/ivq9niswkfz8lk27y1inp6ahc1cklihj-ghc-7.6.3-wrapper/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/ivq9niswkfz8lk27y1inp6ahc1cklihj-ghc-7.6.3-wrapper/bin/hsc2hs
No hscolour found
No hugs found
No jhc found
Using ld found on system at:
/nix/store/agf8fk4xj2aqr3jccfcypqsmvkz3smn8-gcc-wrapper-4.8.2/bin/ld
No lhc found
No lhc-pkg found
No nhc98 found
No pkg-config found
Using ranlib found on system at:
/nix/store/xjvdpqgn2kd4rg0k30z020kxylvlbpx0-binutils-2.23.1/bin/ranlib
Using strip found on system at:
/nix/store/xjvdpqgn2kd4rg0k30z020kxylvlbpx0-binutils-2.23.1/bin/strip
Using tar found on system at:
/nix/store/0x21z9gqd3rdhxffhxdaf1ccilaay4s4-gnutar-1.27.1/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal
builder for `/nix/store/81cwcq0jvq0yd3h278hrzlc1qnhi8asn-haskell-test-ghc7.6.3-1-profiling.drv' failed with exit code 1
error: build of `/nix/store/81cwcq0jvq0yd3h278hrzlc1qnhi8asn-haskell-test-ghc7.6.3-1-profiling.drv' failed
```

This happens because `tastyQuickcheck` overrides the version of `QuickCheck` used to be `QuickCheck 2.7`, which `quickcheckAssertions` uses the default `QuickCheck` version. I think the only way to fix this would be to not allow overriding of package versions for specific haskell libraries, but maybe there is a better way?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2527
