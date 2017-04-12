From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.dbus-core fails to build
Date: Wed, 12 Apr 2017 21:16:09 +0000
Message-ID: <24856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24856
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This probably explains most of it:
```
$ nix-shell -p haskellPackages.dbus-core                                                                                        100 ↵
these derivations will be built:
  /nix/store/5vck0qzxa652q3pb6m33av25r748c02f-dbus-core-0.9.3.drv
building path(s) ‘/nix/store/vc3mfq2zxml7za7b24incb7g52n13sbw-dbus-core-0.9.3’
setupCompilerEnvironmentPhase
Build with /nix/store/hg0ppf88q1rw0q7x3zqhlxbnviq0ddcg-ghc-8.0.2.
unpacking sources
unpacking source archive /nix/store/bw74ws8nm2lkph6sr4zfxr9vs5b9fbkj-dbus-core-0.9.3.tar.gz
source root is dbus-core-0.9.3
setting SOURCE_DATE_EPOCH to timestamp 1340466396 of file dbus-core-0.9.3/tests/Main.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-dbus-core-0.9.3.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-dbus-core-0.9.3.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/vc3mfq2zxml7za7b24incb7g52n13sbw-dbus-core-0.9.3 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-dbus-core-0.9.3.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/vc3mfq2zxml7za7b24incb7g52n13sbw-dbus-core-0.9.3/lib/ghc-8.0.2/dbus-core-0.9.3 --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --enable-tests --ghc-option=-split-sections
Configuring dbus-core-0.9.3...
Setup: Encountered missing dependencies:
binary >=0.4 && <0.6,
bytestring ==0.9.*,
containers >=0.1 && <0.5,
network >=2.2 && <2.4,
text >=0.11.1.5 && <0.12,
unix >=2.2 && <2.6,
vector >=0.7 && <0.10
builder for ‘/nix/store/5vck0qzxa652q3pb6m33av25r748c02f-dbus-core-0.9.3.drv’ failed with exit code 1
error: build of ‘/nix/store/5vck0qzxa652q3pb6m33av25r748c02f-dbus-core-0.9.3.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
### Steps to reproduce
Run `nix-shell -p haskellPackages.dbus-core`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`17.03.939.33bd699008 (Gorilla)`
* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.8`
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`17.03.939.33bd699008`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24856
