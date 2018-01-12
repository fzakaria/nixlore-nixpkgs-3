From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell package gitHUD doesn't build
Date: Fri, 12 Jan 2018 21:15:13 +0000
Message-ID: <33807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33807
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Haskell package gitHUD doesn't build with latest master.

### Steps to reproduce
```
nix-build "<nixpkgs>" -A haskellPackages.gitHUD 
```
Output:
```
these derivations will be built:
  /nix/store/9734f4vggdjfyavizgpp7258zf8j3zc7-gitHUD-1.3.7.drv
building path(s) ‘/nix/store/8anbmlzr1ldq48cgkwmj735zcf958yvh-gitHUD-1.3.7’, ‘/nix/store/v92mdc1lhiwx8w026dpgk4d1dw7jqyf1-gitHUD-1.3.7-doc’
setupCompilerEnvironmentPhase
Build with /nix/store/yffcwqy0qpdvq9d9309dj0skxvdf9nhk-ghc-8.2.2.
unpacking sources
unpacking source archive /nix/store/4pvzgz1asylpqa4hm8g2c7y4442vmham-gitHUD-1.3.7.tar.gz
source root is gitHUD-1.3.7
setting SOURCE_DATE_EPOCH to timestamp 1490984272 of file gitHUD-1.3.7/gitHUD.cabal
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-gitHUD-1.3.7.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-gitHUD-1.3.7.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/8anbmlzr1ldq48cgkwmj735zcf958yvh-gitHUD-1.3.7 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/v92mdc1lhiwx8w026dpgk4d1dw7jqyf1-gitHUD-1.3.7-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-gitHUD-1.3.7.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/8anbmlzr1ldq48cgkwmj735zcf958yvh-gitHUD-1.3.7/lib/ghc-8.2.2/gitHUD-1.3.7 --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --enable-tests --ghc-option=-split-sections
Configuring gitHUD-1.3.7...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:948:20 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:470:12 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:570:20 in Cabal-2.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:174:19 in Cabal-2.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:119:27 in Cabal-2.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
tasty-quickcheck ==0.8.*
builder for ‘/nix/store/9734f4vggdjfyavizgpp7258zf8j3zc7-gitHUD-1.3.7.drv’ failed with exit code 1
error: build of ‘/nix/store/9734f4vggdjfyavizgpp7258zf8j3zc7-gitHUD-1.3.7.drv’ failed
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 18.03.git.aeff308 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-16.09.1787.e1874d0"`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33807
