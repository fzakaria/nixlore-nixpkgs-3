From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build xmonad
Date: Fri, 17 Feb 2017 21:26:38 +0000
Message-ID: <22919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22919
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It seems there is something going on with GHC/XMonad.
Unfortunately, I am unsure what is going on here, or I would attempt to fix it.
This is part of my system upgrade:
```
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable-small/nixos-17.03pre101267.a9584c9/nixexprs.tar.xz’...
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/fwr9fnvw17p1fivbqdzgs3hcp8akwi35-xmonad-extras-0.12.1.drv
  /nix/store/mf2mq4fqrhy0zprykz857apaw4r7nzvh-ghc-8.0.2-with-packages.drv
  /nix/store/lafvwyx1xqa7b79c49h9kpv03ja4q5bp-xmonad-with-packages.drv
  /nix/store/p13iy9ghvadg5wfdkqh981zn85nnqbga-system-path.drv
  /nix/store/y6b68w4pr89sb33vyb47pj9vknhhmvm6-dbus-conf.drv
  /nix/store/8936iv3blkv24cm72djh7ia4ghy08mgx-unit-dbus.service.drv
  /nix/store/c9cyz7azfxsyk6wi1davnckm9sl1gx9z-user-units.drv
  /nix/store/kl61vxg6bclwa4f52c3xchv59yxxwz90-unit-polkit.service.drv
  /nix/store/9jdik10kz28pbcnbschak4qvl1rj4i2y-xsession.drv
  /nix/store/qs8cxbq7fcysxnjwmi1zsyiyc67bjdd5-desktops.drv
  /nix/store/qdh3mbrrnyiib2a0l4nkx1dv8j2kj2jc-slim.cfg.drv
  /nix/store/x734lg1isdfsj4lp350r4h4kg8mafrgl-unit-display-manager.service.drv
  /nix/store/ixmbdc2n2kz02zznrkqf1hyhnph96kin-system-units.drv
  /nix/store/z6wlmavjgw9rzx1d53vh6j9cdskxxi1v-etc.drv
  /nix/store/23swxvngdy7kn0p30qcfaa0z74f7xny8-nixos-system-nixus-17.03pre101267.a9584c9.drv
building path(s) ‘/nix/store/y663mhwn5xm6bhjs6ar00h31pschw3pc-xmonad-extras-0.12.1’
setupCompilerEnvironmentPhase
Build with /nix/store/jpbzm09yjfc8wrwyzrm979qhab1yk55b-ghc-8.0.2.
unpacking sources
unpacking source archive /nix/store/3sc5icl2iychpn0l295wpin8ch3l37pd-xmonad-extras-0.12.1.tar.gz
source root is xmonad-extras-0.12.1
setting SOURCE_DATE_EPOCH to timestamp 1429035598 of file xmonad-extras-0.12.1/XMonad/Util/WindowPropertiesRE.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-xmonad-extras-0.12.1.drv-0/package.conf.d -j8 -threaded
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-xmonad-extras-0.12.1.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/y663mhwn5xm6bhjs6ar00h31pschw3pc-xmonad-extras-0.12.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-xmonad-extras-0.12.1.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/y663mhwn5xm6bhjs6ar00h31pschw3pc-xmonad-extras-0.12.1/lib/ghc-8.0.2/xmonad-extras-0.12.1 --ghc-option=-j8 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests --ghc-option=-split-sections -f-with_hlist -fwith_parsec -fwith_split
Configuring xmonad-extras-0.12.1...
Setup: Encountered missing dependencies:
base <3,
hint >=0.3.3.3 && <0.5,
xmonad >=0.10 && <0.13,
xmonad-contrib >=0.10 && <0.13
builder for ‘/nix/store/fwr9fnvw17p1fivbqdzgs3hcp8akwi35-xmonad-extras-0.12.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/mf2mq4fqrhy0zprykz857apaw4r7nzvh-ghc-8.0.2-with-packages.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/lafvwyx1xqa7b79c49h9kpv03ja4q5bp-xmonad-with-packages.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/p13iy9ghvadg5wfdkqh981zn85nnqbga-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/9jdik10kz28pbcnbschak4qvl1rj4i2y-xsession.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/23swxvngdy7kn0p30qcfaa0z74f7xny8-nixos-system-nixus-17.03pre101267.a9584c9.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/23swxvngdy7kn0p30qcfaa0z74f7xny8-nixos-system-nixus-17.03pre101267.a9584c9.drv’ failed
```
### Steps to reproduce

`nixos-rebuild boot --upgrade`

## Technical details

* System: 17.03pre100900.af3732b (Gorilla)
* Nix version: 1.11.6
* Nixpkgs version: 17.03pre101267.a9584c9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22919
