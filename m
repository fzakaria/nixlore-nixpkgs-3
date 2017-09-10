From: "wldhx" <wldhx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.saltine doesn't build
Date: Sun, 10 Sep 2017 00:37:38 +0000
Message-ID: <29165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29165
X-GitHub-Login: wldhx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Fails during tests.

Manually cloning saltine, generating `.nix` with cabal2nix and running tests works fine.

### Steps to reproduce

```
$ nix-shell -p haskellPackages.saltine
these derivations will be built:
  /nix/store/xf8f5gnqr1094685simav9l806iwiyi1-saltine-0.0.1.0.drv
building path(s) ‘/nix/store/3gn6gb8qgzq40jszfrk6gxd5m462s92p-saltine-0.0.1.0-lib’, ‘/nix/store/5h6hs6mpnrq7wwa9py0p2qlqgfbslaly-saltine-0.0.1.0-doc’, ‘/nix/store/mpbs6f97ilj028g9b4i6dw34bi0840mw-saltine-0.0.1.0-etc’, ‘/nix/store/v5dlhsanz7krvilnhp933b2g0hjj5xvf-saltine-0.0.1.0’
setupCompilerEnvironmentPhase
Build with /nix/store/9hdqgql55k0rhzq2qaxgx3xscw2yf9dn-ghc-8.0.2.
unpacking sources
unpacking source archive /nix/store/m214vx6b597w5a3iqiyzkvn9p54jvpiz-saltine-0.0.1.0.tar.gz

--- SNIP ---

[8 of 9] Compiling AuthProperties   ( tests/AuthProperties.hs, dist/build/tests/tests-tmp/AuthProperties.dyn_o )
[9 of 9] Compiling Main             ( tests/Main.hs, dist/build/tests/tests-tmp/Main.dyn_o )

tests/Main.hs:7:1: error:
    Failed to load interface for ‘SealedBoxProperties’
    Use -v to see a list of the files searched for.
builder for ‘/nix/store/xf8f5gnqr1094685simav9l806iwiyi1-saltine-0.0.1.0.drv’ failed with exit code 1
error: build of ‘/nix/store/xf8f5gnqr1094685simav9l806iwiyi1-saltine-0.0.1.0.drv’ failed
/home/user/.nix-profile/bin/nix-shell: failed to build all dependencies
```

## Technical details

* System: Fedora 25
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "18.03pre114739.d0d905668c"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29165
