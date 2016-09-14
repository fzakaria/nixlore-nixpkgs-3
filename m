From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gtk2hs-buildtools with latest nixos-unstable
Date: Wed, 14 Sep 2016 21:51:18 +0000
Message-ID: <18586.c247167095@nixpkgs.nixlore.dev>
In-Reply-To: <18586@nixpkgs.nixlore.dev>
References: <18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18586#issuecomment-247167095
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskellPackages.gtk2hs-buildtools` builds fine.

Build fails for `haskell.packages.ghc7103.gtk2hs-buildtools` (verified against 7b65daaab45fd3c6fc8c871e4a1f5ab155547068):
```
rasen@ashmalko ~/nixpkgs> nix build haskell.packages.ghc7103.gtk2hs-buildtools
these derivations will be built:
  /nix/store/fqwvkw0sffjdy93208cmzl2dnr2r55n6-gtk2hs-buildtools-0.13.2.1.drv
building path(s) ‘/nix/store/m5gb8myq3apwih45yndw6dg2xmqs07ng-gtk2hs-buildtools-0.13.2.1’
setupCompilerEnvironmentPhase
Build with /nix/store/i18mff3kbhpf4n6bvl779yfm1v1swb86-ghc-7.10.3.
unpacking sources
unpacking source archive /nix/store/js7dzh5scd3gi2969sgmai5hg21f8x8y-gtk2hs-buildtools-0.13.2.1.tar.gz
source root is gtk2hs-buildtools-0.13.2.1
setting SOURCE_DATE_EPOCH to timestamp 1464925415 of file gtk2hs-buildtools-0.13.2.1/src/Gtk2HsSetup.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/rasen/nix-build-gtk2hs-buildtools-0.13.2.1.drv-0/package.conf.d -j8 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/rasen/nix-build-gtk2hs-buildtools-0.13.2.1.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/m5gb8myq3apwih45yndw6dg2xmqs07ng-gtk2hs-buildtools-0.13.2.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/rasen/nix-build-gtk2hs-buildtools-0.13.2.1.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/m5gb8myq3apwih45yndw6dg2xmqs07ng-gtk2hs-buildtools-0.13.2.1/lib/ghc-7.10.3/gtk2hs-buildtools-0.13.2.1 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring gtk2hs-buildtools-0.13.2.1...
Setup: At least the following dependencies are missing:
Cabal >=1.24.0.0 && <1.25
builder for ‘/nix/store/fqwvkw0sffjdy93208cmzl2dnr2r55n6-gtk2hs-buildtools-0.13.2.1.drv’ failed with exit code 1
error: build of ‘/nix/store/fqwvkw0sffjdy93208cmzl2dnr2r55n6-gtk2hs-buildtools-0.13.2.1.drv’ failed
```
