From: "qrilka" <qrilka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: purescript fails to install because of missing dependencies on nixos-unstable
Date: Tue, 15 Aug 2017 13:38:00 +0000
Message-ID: <28296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28296
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

purescript fails to install because of missing dependencies on nixos-unstable

### Steps to reproduce
```
[kirill@qnixos:~]$ nix-env -i purescript
installing ‘purescript-0.11.6’
these derivations will be built:
  /nix/store/mq55vbi8p60k87m4x8b4q9aw80l1mhdb-purescript-0.11.6.drv
building path(s) ‘/nix/store/5kfqdrjididafq5a9vql02nsny4fxlmw-purescript-0.11.6’
setupCompilerEnvironmentPhase
Build with /nix/store/vc269816lgmsk052ipdalx295cn2n5fs-ghc-8.0.2.
unpacking sources
unpacking source archive /nix/store/7s5rz3ipkndrnrh2g0b6afwqsbgsasnl-purescript-0.11.6.tar.gz
source root is purescript-0.11.6
setting SOURCE_DATE_EPOCH to timestamp 1499650561 of file purescript-0.11.6/purescript.cabal
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-purescript-0.11.6.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-purescript-0.11.6.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/5kfqdrjididafq5a9vql02nsny4fxlmw-purescript-0.11.6 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-purescript-0.11.6.drv-0/package.conf.d --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --disable-executable-dynamic --disable-tests --ghc-option=-split-sections
Configuring purescript-0.11.6...
Setup: Encountered missing dependencies:
Glob ==0.7.*, blaze-html >=0.8.1 && <0.9
builder for ‘/nix/store/mq55vbi8p60k87m4x8b4q9aw80l1mhdb-purescript-0.11.6.drv’ failed with exit code 1
error: build of ‘/nix/store/mq55vbi8p60k87m4x8b4q9aw80l1mhdb-purescript-0.11.6.drv’ failed
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
[kirill@qnixos:~]$ nixos-version
17.09pre112893.059d722e5c (Hummingbird)
```
* Nix version: (run `nix-env --version`)
```
[kirill@qnixos:~]$ nix-env --version
nix-env (Nix) 1.11.13
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
[kirill@qnixos:~]$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09pre112893.059d722e5c"
```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
[kirill@qnixos:~]$ grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = false
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28296
