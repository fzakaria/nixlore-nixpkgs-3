From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.moto's dependencies collide with each other
Date: Tue, 23 Jul 2019 03:43:02 +0000
Message-ID: <65287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65287
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

python3Packages.moto depend on:
- python3Packages.jsondiff provides `/bin/.jsondiff-wrapped`.
- python3Packages.cfn-lint which depends on jsonpatch which also provides `/bin/.jsondiff-wrapped`.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell --show-trace -E '(with import ./. {}; (python3.withPackages(ps: [ ps.moto ])).env)'`

**Expected behavior**
A shell with the library `moto` available to Python scripts.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.11, NixOS, 19.09pre-git (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `""`
 - channels(kalbasit): `"home-manager-18.09, nixpkgs-18.09.932.09195057114"`
 - channels(yl): `""`
 - nixpkgs: `/run/current-system/nixpkgs`


AND

 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(yl): `"darwin, nixpkgs-19.09pre185256.5b8b5a694c7"`
 - nixpkgs: `/run/current-system/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.moto
```

cc @FRidh @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65287
