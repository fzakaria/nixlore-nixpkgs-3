From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pname for criterion conflicts with same name Haskell package
Date: Mon, 09 Dec 2019 10:37:41 +0000
Message-ID: <75354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75354
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The package name for packages `haskellPackages.criterion` and `criterion` are the same (`criterion`) and I suspect that this may cause problems down the line.

**To Reproduce**
Steps to reproduce the behavior:  
 1. Running `nix-env -i criterion` on `nixpkgs` installs `nixpkgs.criterion`, while one could reasonably expect it to install `nixpkgs.haskellPackages.criterion` instead

**Expected behavior**
The package names should be different to prevent collision.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8-zen1-1-zen, Arch Atomic, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(karim): `"nixpkgs-20.03pre202062.84d582f4c6d"`
 - nixpkgs: `/home/karim/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
    - haskellPackages.criterion
    - criterion
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75354
