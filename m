From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?AgdaStdlib_=E2=80=93_permission_denied_in_build?=
Date: Sun, 08 May 2016 20:32:28 +0000
Message-ID: <15306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15306
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of Agda 2.5.1 (which comes on the latest nixos-unstable release), both nixpkgs' agda-stdlib (from git nominally at version 2.4.2.3) and an updated version (v0.12, the most recent .tar.gz release) fail to build. Some modules are checked successfully, but it gets stuck at `Agda.Builtin.Unit` (the first builtin module it finds). For this module only, it tries to write to `/nix/store/`.

Output:

```
building path(s) ‘/nix/store/p8nqivxn3zr6mmwis8xgyshjgqhdxgf8-agda-stdlib-v0.12’
unpacking sources
unpacking source archive /nix/store/yr0h4ia34i9q6mqnslqgm1a5draksxyg-v0.12.tar.gz
source root is agda-stdlib-0.12
setting SOURCE_DATE_EPOCH to timestamp 1460834616 of file agda-stdlib-0.12/.travis.yml
patching sources
configuring
no configure script, doing nothing
building
Checking Everything (/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/Everything.agda).
 Checking Algebra (/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/src/Algebra.agda).
  Checking Relation.Binary (/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/src/Relation/Binary.agda).
   Checking Data.Product (/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/src/Data/Product.agda).
    Checking Function (/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/src/Function.agda).
     Checking Level (/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/src/Level.agda).
     Finished Level.
    Finished Function.
    Checking Relation.Nullary (/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/src/Relation/Nullary.agda).
     Checking Data.Empty (/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/src/Data/Empty.agda).
     Finished Data.Empty.
    Finished Relation.Nullary.
   Finished Data.Product.
   Checking Data.Sum (/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/src/Data/Sum.agda).
    Checking Data.Maybe.Base (/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/src/Data/Maybe/Base.agda).
     Checking Data.Bool.Base (/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/src/Data/Bool/Base.agda).
      Checking Data.Unit.Base (/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/src/Data/Unit/Base.agda).
       Checking Agda.Builtin.Unit (/nix/store/qpzrr8ymvh7ay5z96fci0qp71n4x990k-Agda-2.5.1/share/x86_64-linux-ghc-7.10.3/Agda-2.5.1/lib/prim/Agda/Builtin/Unit.agda).
Failed to write interface /nix/store/qpzrr8ymvh7ay5z96fci0qp71n4x990k-Agda-2.5.1/share/x86_64-linux-ghc-7.10.3/Agda-2.5.1/lib/prim/Agda/Builtin/Unit.agdai.
/tmp/nix-build-agda-stdlib-v0.12.drv-0/agda-stdlib-0.12/src/Data/Unit/Base.agda:13,13-30
/nix/store/qpzrr8ymvh7ay5z96fci0qp71n4x990k-Agda-2.5.1/share/x86_64-linux-ghc-7.10.3/Agda-2.5.1/lib/prim/Agda/Builtin/Unit.agdai:
openBinaryFile: permission denied (Permission denied)
builder for ‘/nix/store/z7nzphrz1m57mzp7516w53sl5nfa7a81-agda-stdlib-v0.12.drv’ failed with exit code 1
error: build of ‘/nix/store/z7nzphrz1m57mzp7516w53sl5nfa7a81-agda-stdlib-v0.12.drv’ failed
```
### Steps to reproduce

```
nix-build -A AgdaStdlib
```
## Technical details
- System: 16.09.git.39b3345 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09.git.39b3345"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15306
