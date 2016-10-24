From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't use HaskellPackages.servant_0_9
Date: Mon, 24 Oct 2016 10:42:57 +0000
Message-ID: <19819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19819
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to use `haskellPackages.servant_0.9` results in a compilation error:
```
src/Servant/API/ContentTypes.hs:93:1: error:
    Failed to load interface for ‘Web.FormUrlEncoded’
    Use -v to see a list of the files searched for.
```
### Steps to reproduce

→ nix-shell -p '(import <nixpkgs> {}).haskellPackages.ghcWithPackages (p: with p; [servant_0_9])'
## Technical details
- System:
  → nixos-version
  16.09.824.e4fb65a (Flounder)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19819
