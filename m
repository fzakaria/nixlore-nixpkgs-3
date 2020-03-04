From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install vinyl, or anything that depends on it
Date: Wed, 04 Mar 2020 01:04:20 +0000
Message-ID: <81667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81667
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I went to install the haskell package `pkgs.haskellPackages.Frames`, and but it fails, since a package it depends on, vinyl, depends on an older version of hspec. It gives the error:
```
Setup: Encountered missing dependencies:
hspec >=2.2.4 && <2.7
```
**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA haskellPackages.Frames

**Expected behavior**

I can install this haskell package.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.7, NixOS, 20.09pre215333.42f0be81ae0 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(jon): `"home-manager, home-manager-sway, nixpkgs-20.09pre214168.686274ea62c"`
 - channels(root): `"nixos-20.09pre215333.42f0be81ae0"`
 - nixpkgs: `/home/jon/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81667
