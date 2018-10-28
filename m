From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: melpa and melpa-stable packages: update to latest
Date: Sun, 28 Oct 2018 06:15:44 +0000
Message-ID: <49321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49321
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Emacs MELPA and MELPA-stable packages have not been updated in a while, and should be bumped.

I've tried to run the instructions listed in `melpa-packages.nix`, but they fail on my machine, with
```
[1 of 1] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/ll78h0w10qjw85z95wm6nhx5gp0qjv5w-hnix-0.5.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/2nrvb3grhb5bip7ywmms7nlg7vs5gpnj-hnix-0.5.1-doc/share/doc --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --disable-executable-dynamic --disable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/v4fkzi98745wi8psjdvfsp8nn6ygx9ww-ncurses-6.1/lib --extra-lib-dirs=/nix/store/hwkkw10kb5w600c3dvv061gn1ld5fbja-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/v4fkzi98745wi8psjdvfsp8nn6ygx9ww-ncurses-6.1/lib
Setup: No cabal file found.
Please create a package description file <pkgname>.cabal
builder for '/nix/store/7dvjfm87adgykpn2ij6hi05m2x8b23vy-hnix-0.5.1.drv' failed with exit code 1
cannot build derivation '/nix/store/jgj2k69hkgpa28gcxrq6w8q8bqdw7392-emacs2nix-0.1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jgj2k69hkgpa28gcxrq6w8q8bqdw7392-emacs2nix-0.1.0.0.drv' failed
```
so my guess is that the derivation for `hnix` is broken.

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49321
