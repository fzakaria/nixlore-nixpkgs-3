From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?stack_on_ghc821.ghcWithPackages_is_broken_-_Setup.hs:7:31:_erro?= =?utf-8?q?r_Module_=E2=80=98Distribution.Package=E2=80=99_does_not_export?= =?utf-8?q?_=E2=80=98PackageName(PackageName)=E2=80=99?=
Date: Mon, 30 Oct 2017 19:34:33 +0000
Message-ID: <30998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30998
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
these derivations will be built:
  /nix/store/6wxnab11b3p4a415a42d02gpgm9pwx74-stack-1.5.1.drv
  /nix/store/jgknsn69myqnwgik1smi9yzi4086i7cv-ghc-8.2.1-with-packages.drv
building path(s) ‘/nix/store/7p3xcx4whj0lxf6jjd3bjwm8cik7xip4-stack-1.5.1-doc’, ‘/nix/store/n8br2srg99rmg0njsmln0pky05f8g6p2-stack-1.5.1’
setupCompilerEnvironmentPhase
Build with /nix/store/54dxprcv01z4hllcdhwqn93l4rh83sy6-ghc-8.2.1.
unpacking sources
unpacking source archive /nix/store/kxcm0cadj2g9lz9lggvh9zklgh2wg4hk-stack-1.5.1.tar.gz
source root is stack-1.5.1
setting SOURCE_DATE_EPOCH to timestamp 1501749429 of file stack-1.5.1/stack.cabal
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/stack-1.5.1/revision/1.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-stack-1.5.1.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-stack-1.5.1.drv-0/Main.o )

Setup.hs:7:31: error:
    Module
    ‘Distribution.Package’
    does not export
    ‘PackageName(PackageName)’
  |
7 | import Distribution.Package ( PackageName(PackageName), PackageId, InstalledPackageId, packageVersion, packageName )
  |                               ^^^^^^^^^^^^^^^^^^^^^^^^
builder for ‘/nix/store/6wxnab11b3p4a415a42d02gpgm9pwx74-stack-1.5.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/jgknsn69myqnwgik1smi9yzi4086i7cv-ghc-8.2.1-with-packages.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jgknsn69myqnwgik1smi9yzi4086i7cv-ghc-8.2.1-with-packages.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

### Steps to reproduce

    nix-shell -p "haskell.packages.ghc821.ghcWithPackages (pkgs: [pkgs.stack])"

## Technical details

* System: 17.09.1905.a0b50eab59 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1905.a0b50eab59
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30998
