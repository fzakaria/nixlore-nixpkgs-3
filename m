From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-mod does not build with ghc-8.0.1 in NixOS unstable
Date: Fri, 05 Aug 2016 13:29:25 +0000
Message-ID: <17534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17534
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When rebuilding unstable NixOS, compilation of package `ghc-mod` fails with the following in the output:
```
[...]
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/n89kpr644iq3w6d8nbk7d0rp8fjsl31v-ghc-mod-5.6.0.0.drv
  /nix/store/m23ydw2lr566sygf11jc0vb7mdspsxhc-ghc-8.0.1.drv
  /nix/store/g87bwbb9hqnhbqm8zxv98ljmg44sv39b-system-path.drv
  /nix/store/m18drfcqkvz6h5cs1fdzzkksn17jkr0v-xsession.drv
  /nix/store/6zy9spc8339cyvvp0j2z2np4767969fz-desktops.drv
  /nix/store/35s4hx2407cs9ym8kv0v8jwdg0fkaiil-lightdm.conf.drv
  /nix/store/9gwhji1222mppj3k2i2wmibziaf2ivih-dbus-conf.drv
  /nix/store/d31pihf1xspbglgml8m4q7kxn8jpn3ka-unit-dbus.service.drv
  /nix/store/j713yjh01j9fxjgqb31jh6msd7gmgjyn-unit-polkit.service.drv
  /nix/store/7pxnfcqm6b2z6df00z5kwfz7x7qd8ayi-system-units.drv
  /nix/store/rwcdd340i6jsrq1vdrcw00rlvbjzdn21-etc.drv
  /nix/store/gynfmarcj65yzzdj7yj48hpmpkbihkh7-nixos-system-jrm.no-ip.org-16.09pre87928.3f3d18c.drv
building path(s) ‘/nix/store/fkmbdr4njazr365afb3gdkyfdflf820s-ghc-mod-5.6.0.0’
setupCompilerEnvironmentPhase
Build with /nix/store/526zk5ixdxbkcf1zja33y469f2ijdvp1-ghc-8.0.1.
unpacking sources
unpacking source archive /nix/store/5jxrixq71w85xs3gvjlj78r4xrzcwmb5-ghc-mod-f2c7b01e372dd8c516b1ccbe5a1025cc7814347c-src
source root is ghc-mod-f2c7b01e372dd8c516b1ccbe5a1025cc7814347c-src
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-ghc-mod-5.6.0.0.drv-0/package.conf.d -j8 -threaded
[1 of 5] Compiling NotCPP.Utils     ( NotCPP/Utils.hs, /tmp/nix-build-ghc-mod-5.6.0.0.drv-0/NotCPP/Utils.o )
[2 of 5] Compiling NotCPP.LookupValueName ( NotCPP/LookupValueName.hs, /tmp/nix-build-ghc-mod-5.6.0.0.drv-0/NotCPP/LookupValueName.o )
[3 of 5] Compiling NotCPP.Declarations ( NotCPP/Declarations.hs, /tmp/nix-build-ghc-mod-5.6.0.0.drv-0/NotCPP/Declarations.o )
[4 of 5] Compiling SetupCompat      ( SetupCompat.hs, /tmp/nix-build-ghc-mod-5.6.0.0.drv-0/SetupCompat.o )

SetupCompat.hs:144:38: warning: [-Wdeprecations]
    In the use of type constructor or class ‘InstalledPackageId’
    (imported from Distribution.Simple, but defined in Distribution.Package):
    Deprecated: "Use UnitId instead"

SetupCompat.hs:180:36: warning: [-Wdeprecations]
    In the use of type constructor or class ‘InstalledPackageId’
    (imported from Distribution.Simple, but defined in Distribution.Package):
    Deprecated: "Use UnitId instead"
[5 of 5] Compiling Main             ( Setup.hs, /tmp/nix-build-ghc-mod-5.6.0.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/fkmbdr4njazr365afb3gdkyfdflf820s-ghc-mod-5.6.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-ghc-mod-5.6.0.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/fkmbdr4njazr365afb3gdkyfdflf820s-ghc-mod-5.6.0.0/lib/ghc-8.0.1/ghc-mod-5.6.0.0 --enable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests
Configuring ghc-mod-5.5.0.0...
[...]
builder for ‘/nix/store/n89kpr644iq3w6d8nbk7d0rp8fjsl31v-ghc-mod-5.6.0.0.drv’ failed with exit code 2
```
It seems that the source code for version 5.5.0.0 is being used instead of 5.6.0.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  `16.09pre87916.8983df7 (Flounder)`
- Nix version: (run `nix-env --version`)
  `nix-env (Nix) 1.11.2`
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  `"16.09pre87928.3f3d18c"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17534
