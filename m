From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Agda 2.6.1 slow at loading primitive modules
Date: Tue, 31 Mar 2020 09:47:30 +0000
Message-ID: <83864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83864
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The new version of Agda is working fine on other systems, but not NixOS. I've reported a bit more about what is known at https://github.com/NixOS/cabal2nix/issues/447.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Agda 2.6.1
2. Load any `.agda` file (e.g, `echo module Main where >Main.agda && agda Main.agda`)

**Expected behavior**
Agda checks the file quickly and exits.

**Additional context**
Issue in the Agda repository: agda/agda#4526

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.25, NixOS, 20.09.git.9c9007b5108 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - nixpkgs: `/home/james/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: agda haskellPackages.Agda
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83864
