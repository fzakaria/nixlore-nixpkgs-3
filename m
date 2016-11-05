From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot compile haskellPackages.reflex
Date: Sat, 05 Nov 2016 21:45:40 +0000
Message-ID: <20200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20200
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskellPackages.reflex` gives error message when building:
```
Configuring reflex-0.4.0...
Setup: Encountered missing dependencies:
base >=4.7 && <4.9,
template-haskell >=2.9 && <2.11,
these >=0.4 && <0.7
```
Full output:
```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/pgymfhkpfc0zdc2qmdggc8w8zrmk9ab5-reflex-0.4.0.drv
  /nix/store/vcall3mpjchb6fqldlmnin3i2mks49nf-system-path.drv
  /nix/store/j9wvi7vvr0xki1xfg56kgqa13ra0q9ca-dbus-conf.drv
  /nix/store/b10dm1fqjjg443ggz6pr47bkpld1q648-unit-dbus.service.drv
  /nix/store/8rxkjs4fvjpm0b5y7kq0lg88ds1gg1pz-user-units.drv
  /nix/store/faa7q4sgd977nsx2rp5b75l93g08slqg-unit-dbus.service.drv
  /nix/store/lcbghmaail84bl0cmbd53mrkzbbsqnb6-unit-polkit.service.drv
  /nix/store/k4pcp143zk7rarg0mcp8j2wkpyi87m4b-system-units.drv
  /nix/store/imqdw3883lj4klmi5pwyi6j1kjg5nm4l-etc.drv
  /nix/store/c49hhl6fd3fzmbhbnw6zlj7j2dj8v07b-nixos-system-simendsjo-macbook-16.09.929.80cbb8a.drv
building path(s) ‘/nix/store/p1khd6krb8xgzfm4pw9fn05ay6db8b7i-reflex-0.4.0’
setupCompilerEnvironmentPhase
Build with /nix/store/2gibm58q01bigb6xxbnyw9fv871qaxc9-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/0s201yaa0lfp1v9h1g1k20kq091zw165-reflex-0.4.0.tar.gz
source root is reflex-0.4.0
setting SOURCE_DATE_EPOCH to timestamp 1454910844 of file reflex-0.4.0/test/Reflex/Test/CrossImpl.hs
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/reflex-0.4.0/revision/2.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-reflex-0.4.0.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-reflex-0.4.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/p1khd6krb8xgzfm4pw9fn05ay6db8b7i-reflex-0.4.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-reflex-0.4.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/p1khd6krb8xgzfm4pw9fn05ay6db8b7i-reflex-0.4.0/lib/ghc-8.0.1/reflex-0.4.0 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring reflex-0.4.0...
Setup: Encountered missing dependencies:
base >=4.7 && <4.9,
template-haskell >=2.9 && <2.11,
these >=0.4 && <0.7
builder for ‘/nix/store/pgymfhkpfc0zdc2qmdggc8w8zrmk9ab5-reflex-0.4.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/vcall3mpjchb6fqldlmnin3i2mks49nf-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c49hhl6fd3fzmbhbnw6zlj7j2dj8v07b-nixos-system-simendsjo-macbook-16.09.929.80cbb8a.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/c49hhl6fd3fzmbhbnw6zlj7j2dj8v07b-nixos-system-simendsjo-macbook-16.09.929.80cbb8a.drv’ failed
```
### Steps to reproduce
1) Add `hackellPackages.reflex` to configuration.nix
2) Run `sudo nixos-rebuild switch`

## Technical details

* System: 16.09.929.80cbb8a (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.929.80cbb8a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20200
