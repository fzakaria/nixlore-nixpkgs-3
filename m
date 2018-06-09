From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.dmenu-pmount fails to build
Date: Sat, 09 Jun 2018 14:28:00 +0000
Message-ID: <41756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41756
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package `haskellPackages.dmenu-pmount` fails to build on channel 18.03.
I don't have any experience with haskell and the nix part of building those packages, but if anyone has an idea how to fix it, I would love to help and create a PR.

```
$> nix-shell -p haskellPackages.dmenu-pmount
these derivations will be built:
  /nix/store/w5xim94ijzk5qxgwdc31g57dmgrj1fyb-dmenu-0.3.1.1.drv
  /nix/store/87m75kz0r23l2ynrxk621bmdfwklqr3p-dmenu-pmount-0.1.0.1.drv
building '/nix/store/w5xim94ijzk5qxgwdc31g57dmgrj1fyb-dmenu-0.3.1.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/hjvv3ayhyddz2piydw8rra85pczbsz9j-ghc-8.2.2.
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/6rsi5fgmj6iblj9zjzh7i9prmay143fj-dmenu-0.3.1.1.tar.gz
source root is dmenu-0.3.1.1
setting SOURCE_DATE_EPOCH to timestamp 1484843134 of file dmenu-0.3.1.1/src/DMenu/Run.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-dmenu-0.3.1.1.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-dmenu-0.3.1.1.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/bg9i0svc85cgfpv4s83y9qqgharacg48-dmenu-0.3.1.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/2viwgqdk8f3f4l971ai3c1w3djp9vl2j-dmenu-0.3.1.1-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-dmenu-0.3.1.1.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/bg9i0svc85cgfpv4s83y9qqgharacg48-dmenu-0.3.1.1/lib/ghc-8.2.2/dmenu-0.3.1.1 --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --enable-tests --ghc-option=-split-sections --extra-lib-dirs=/nix/store/069g827lh3hrhp4vkcq3rsh5jh65pm3l-ncurses-6.0-20171125/lib --extra-lib-dirs=/nix/store/8qfd8gx0j3yzamkrbrfz5kc00h4cqd1q-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/069g827lh3hrhp4vkcq3rsh5jh65pm3l-ncurses-6.0-20171125/lib
Configuring dmenu-0.3.1.1...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:948:20 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:470:12 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:570:20 in Cabal-2.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:174:19 in Cabal-2.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:119:27 in Cabal-2.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
process ==1.4.*
builder for '/nix/store/w5xim94ijzk5qxgwdc31g57dmgrj1fyb-dmenu-0.3.1.1.drv' failed with exit code 1
cannot build derivation '/nix/store/87m75kz0r23l2ynrxk621bmdfwklqr3p-dmenu-pmount-0.1.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/87m75kz0r23l2ynrxk621bmdfwklqr3p-dmenu-pmount-0.1.0.1.drv' failed
```

### Steps to reproduce

Run `nix-shell -p haskellPackages.dmenu-pmount`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.132618.0f73fef53a9 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.03.132618.0f73fef53a9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41756
