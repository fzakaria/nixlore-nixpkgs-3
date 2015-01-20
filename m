From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [HaskellNG] ncurses: type specifiers do not form a legal ANSI C(89) type.
Date: Tue, 20 Jan 2015 17:06:38 +0000
Message-ID: <5873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5873
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm keeping covering grounds of FFI-libraries:

Same setup as in NixOS#5863
```
building path(s) ‘/nix/store/2wbm6qh10mr27fr7yapjxaf31pp2r83s-haskell-ncurses-0.2.11’
building /nix/store/2wbm6qh10mr27fr7yapjxaf31pp2r83s-haskell-ncurses-0.2.11
setupCompilerEnvironmentPhase
Building with /nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4.
unpacking sources
unpacking source archive /nix/store/czwh34p76zmls4c86vdf8x41gdm1vmkb-ncurses-0.2.11.tar.gz
source root is ncurses-0.2.11
patching sources
jailbreakPhase
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-ncurses-0.2.11.drv-0/package.conf.d -j1
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-ncurses-0.2.11.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/2wbm6qh10mr27fr7yapjxaf31pp2r83s-haskell-ncurses-0.2.11 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=cc --package-db=/tmp/nix-build-haskell-ncurses-0.2.11.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/2wbm6qh10mr27fr7yapjxaf31pp2r83s-haskell-ncurses-0.2.11/lib/ghc-7.8.4/ncurses-0.2.11 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests --extra-include-dirs=/nix/store/d6m9m2wqaymfiwbx11frdsm1cz7qjkdm-ncurses-5.9/include --extra-lib-dirs=/nix/store/d6m9m2wqaymfiwbx11frdsm1cz7qjkdm-ncurses-5.9/lib
Configuring ncurses-0.2.11...
Flags chosen: force-c2hs-newtype-pointer-hooks=False,
force-narrow-library=False, use-pkgconfig=False
Dependency base >=4.0 && <5.0: using base-4.7.0.2
Dependency containers >=0.2: using containers-0.5.5.1
Dependency text >=0.7: using text-1.2.0.4
Dependency transformers >=0.2: using transformers-0.3.0.0
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/ghc --info
Using Cabal-1.18.1.5 compiled by ghc-7.8
Using compiler: ghc-7.8.4
Using install prefix:
/nix/store/2wbm6qh10mr27fr7yapjxaf31pp2r83s-haskell-ncurses-0.2.11
Binaries installed in:
/nix/store/2wbm6qh10mr27fr7yapjxaf31pp2r83s-haskell-ncurses-0.2.11/bin
Libraries installed in:
/nix/store/2wbm6qh10mr27fr7yapjxaf31pp2r83s-haskell-ncurses-0.2.11/lib/ghc-7.8.4/ncurses-0.2.11
Private binaries installed in:
/nix/store/2wbm6qh10mr27fr7yapjxaf31pp2r83s-haskell-ncurses-0.2.11/libexec
Data files installed in:
/nix/store/2wbm6qh10mr27fr7yapjxaf31pp2r83s-haskell-ncurses-0.2.11/share/x86_64-linux-ghc-7.8.4/ncurses-0.2.11
Documentation installed in:
/nix/store/2wbm6qh10mr27fr7yapjxaf31pp2r83s-haskell-ncurses-0.2.11/share/doc/x86_64-linux-ghc-7.8.4/ncurses-0.2.11
Configuration files installed in:
/nix/store/2wbm6qh10mr27fr7yapjxaf31pp2r83s-haskell-ncurses-0.2.11/etc
No alex found
Using ar found on system at:
/nix/store/wr5c9d4mjb4c7gqvpv2qzg2z4h4lry17-binutils-2.23.1/bin/ar
Using c2hs version 0.21.1 found on system at:
/nix/store/8fr5263sz9r3k7r5s2mzi68hcrvhwjkg-c2hs-0.21.1/bin/c2hs
No cpphs found
No ffihugs found
Using gcc version 4.8.4 given by user at:
/nix/store/ng41cx2qbqmr81b4cvxvm9qi80kbasv0-gcc-wrapper-4.8.4/bin/cc
Using ghc version 7.8.4 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/ghc
Using ghc-pkg version 7.8.4 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/ghc-pkg
No greencard found
Using haddock version 2.14.3 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/haddock
No happy found
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/hsc2hs
Using hscolour version 1.20 found on system at:
/nix/store/wi6skx39j7rqk699fbgiffr27c5rfsn4-hscolour-1.20.3/bin/HsColour
No hugs found
No jhc found
Using ld found on system at:
/nix/store/ng41cx2qbqmr81b4cvxvm9qi80kbasv0-gcc-wrapper-4.8.4/bin/ld
No lhc found
No lhc-pkg found
No nhc98 found
No pkg-config found
Using ranlib found on system at:
/nix/store/wr5c9d4mjb4c7gqvpv2qzg2z4h4lry17-binutils-2.23.1/bin/ranlib
Using strip found on system at:
/nix/store/wr5c9d4mjb4c7gqvpv2qzg2z4h4lry17-binutils-2.23.1/bin/strip
Using tar found on system at:
/nix/store/k9ama576yfrfx1837rg4rrilma8pnwks-gnutar-1.27.1/bin/tar
No uhc found
building
Building ncurses-0.2.11...
Preprocessing library ncurses-0.2.11...
c2hs: Errors during expansion of binding hooks:

/nix/store/d6m9m2wqaymfiwbx11frdsm1cz7qjkdm-ncurses-5.9/include/curses.h:405: (column 2) [ERROR]  >>> Illegal type!
  The type specifiers of this declaration do not form a legal ANSI C(89) type.

builder for ‘/nix/store/7ccfr2sbc49miqr8s1ks8viwh06jn70v-haskell-ncurses-0.2.11.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/rssjc09jydb3qxc43b71xb5sjp8gj57h-ghc-7.8.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/rssjc09jydb3qxc43b71xb5sjp8gj57h-ghc-7.8.4.drv’ failed

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5873
