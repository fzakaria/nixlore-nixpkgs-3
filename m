From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell wxc doesn't install
Date: Fri, 20 Feb 2015 17:51:37 +0000
Message-ID: <6478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6478
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think wxc.nix should have wxGTK29 or wxGTK30 instead of wxGTK...

```
these derivations will be built:
  /nix/store/yd8fc52a6scx0jb4kdaaia08li5fm9im-haskell-wxc-0.91.0.0.drv
  /nix/store/awgrrm8fjsr0zc1bq21qigvy3c4d5h4d-haskell-wxcore-0.91.0.0.drv
  /nix/store/i4a76l35msp7wrbwh57cjdmq6rl119dp-haskell-wx-0.91.0.0.drv
  /nix/store/pj7856shq9f7gij5fawzz5x649ccx4s7-ghc-7.8.4.drv
building path(s) ‘/nix/store/53xxl7yc6x7h9s55x9kh1l62qifvjhww-haskell-wxc-0.91.0.0’
building /nix/store/53xxl7yc6x7h9s55x9kh1l62qifvjhww-haskell-wxc-0.91.0.0
setupCompilerEnvironmentPhase
Building with /nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4.
unpacking sources
unpacking source archive /nix/store/zn2jm2xzb9alazxd0zrsk61jgr7p7jhx-wxc-0.91.0.0.tar.gz
source root is wxc-0.91.0.0
patching sources
jailbreakPhase
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-wxc-0.91.0.0.drv-0/package.conf.d -j8
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-wxc-0.91.0.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/53xxl7yc6x7h9s55x9kh1l62qifvjhww-haskell-wxc-0.91.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=cc --package-db=/tmp/nix-build-haskell-wxc-0.91.0.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/53xxl7yc6x7h9s55x9kh1l62qifvjhww-haskell-wxc-0.91.0.0/lib/ghc-7.8.4/wxc-0.91.0.0 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests --extra-include-dirs=/nix/store/i0pfzqlzdc02qsiv22f9nax3i0012bl2-libX11-1.6.2/include --extra-lib-dirs=/nix/store/i0pfzqlzdc02qsiv22f9nax3i0012bl2-libX11-1.6.2/lib --extra-include-dirs=/nix/store/pd223mz7xrdc3l44z0ml0k2cphr55pyc-libxcb-1.11/include --extra-lib-dirs=/nix/store/pd223mz7xrdc3l44z0ml0k2cphr55pyc-libxcb-1.11/lib --extra-include-dirs=/nix/store/vvkl96h7sj1pgy5z5p8i9mh6g6w5b4w6-xproto-7.0.26/include --extra-lib-dirs=/nix/store/vvkl96h7sj1pgy5z5p8i9mh6g6w5b4w6-xproto-7.0.26/lib --extra-include-dirs=/nix/store/s7c61yy1g1855l7lz237pb3xmv9c8xb3-kbproto-1.0.6/include --extra-lib-dirs=/nix/store/s7c61yy1g1855l7lz237pb3xmv9c8xb3-kbproto-1.0.6/lib --extra-include-dirs=/nix/store/qjdmy5xd86wrcqpl66697i04rfj4mvrk-mesa-10.2.9/include --extra-lib-dirs=/nix/store/qjdmy5xd86wrcqpl66697i04rfj4mvrk-mesa-10.2.9/lib --extra-include-dirs=/nix/store/331xl11ivgrivm1byvfa1bfyzvdp81ha-wxGTK-2.8.12.1/include --extra-lib-dirs=/nix/store/331xl11ivgrivm1byvfa1bfyzvdp81ha-wxGTK-2.8.12.1/lib
Configuring wxc-0.91.0.0...
Dependency base ==4.*: using base-4.7.0.2
Dependency wxdirect >=0.90.1.1: using wxdirect-0.91.0.0

  Warning: No config found to match: /nix/store/331xl11ivgrivm1byvfa1bfyzvdp81ha-wxGTK-2.8.12.1/bin/wx-config --version=3.0 --version-full
           in /nix/store/331xl11ivgrivm1byvfa1bfyzvdp81ha-wxGTK-2.8.12.1/lib/wx/config
  If you require this configuration, please install the desired
  library build.  If this is part of an automated configuration
  test and no other errors occur, you may safely ignore it.
  You may use wx-config --list to see all configs available in
  the default prefix.

readProcess failed: readProcess: wx-config "--version=3.0" "--version-full" (exit 1): failed

  Warning: No config found to match: /nix/store/331xl11ivgrivm1byvfa1bfyzvdp81ha-wxGTK-2.8.12.1/bin/wx-config --version=2.9 --version-full
           in /nix/store/331xl11ivgrivm1byvfa1bfyzvdp81ha-wxGTK-2.8.12.1/lib/wx/config
  If you require this configuration, please install the desired
  library build.  If this is part of an automated configuration
  test and no other errors occur, you may safely ignore it.
  You may use wx-config --list to see all configs available in
  the default prefix.

readProcess failed: readProcess: wx-config "--version=2.9" "--version-full" (exit 1): failed
/nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4/bin/ghc --info
Using Cabal-1.18.1.5 compiled by ghc-7.8
Using compiler: ghc-7.8.4
Using install prefix:
/nix/store/53xxl7yc6x7h9s55x9kh1l62qifvjhww-haskell-wxc-0.91.0.0
Binaries installed in:
/nix/store/53xxl7yc6x7h9s55x9kh1l62qifvjhww-haskell-wxc-0.91.0.0/bin
Libraries installed in:
/nix/store/53xxl7yc6x7h9s55x9kh1l62qifvjhww-haskell-wxc-0.91.0.0/lib/ghc-7.8.4/wxc-0.91.0.0
Private binaries installed in:
/nix/store/53xxl7yc6x7h9s55x9kh1l62qifvjhww-haskell-wxc-0.91.0.0/libexec
Data files installed in:
/nix/store/53xxl7yc6x7h9s55x9kh1l62qifvjhww-haskell-wxc-0.91.0.0/share/x86_64-linux-ghc-7.8.4/wxc-0.91.0.0
Documentation installed in:
/nix/store/53xxl7yc6x7h9s55x9kh1l62qifvjhww-haskell-wxc-0.91.0.0/share/doc/x86_64-linux-ghc-7.8.4/wxc-0.91.0.0
Configuration files installed in:
/nix/store/53xxl7yc6x7h9s55x9kh1l62qifvjhww-haskell-wxc-0.91.0.0/etc
No alex found
Using ar found on system at:
/nix/store/wr5c9d4mjb4c7gqvpv2qzg2z4h4lry17-binutils-2.23.1/bin/ar
No c2hs found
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
Setup: This version of wxc requires one of the following wxWidgets versions to be available: ["3.0","2.9"]
builder for ‘/nix/store/yd8fc52a6scx0jb4kdaaia08li5fm9im-haskell-wxc-0.91.0.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/pj7856shq9f7gij5fawzz5x649ccx4s7-ghc-7.8.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/pj7856shq9f7gij5fawzz5x649ccx4s7-ghc-7.8.4.drv’ failed
/home/miguel/.nix-profile/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6478
