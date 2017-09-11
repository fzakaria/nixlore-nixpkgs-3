From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: package.env is broken for nix-shell
Date: Mon, 11 Sep 2017 03:35:01 +0000
Message-ID: <29225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29225
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've tried dozens of configurations, but simply put `nix-shell` around a `package.env` isn't working (`ghc-pkg list` shows boot packages only).

### Steps to reproduce
```bash
nix-shell -E '(import <nixpkgs> {}).haskellPackages.stack.env' --run 'ghc-pkg list'
```
shows boot packages only.

I've confirmed that older versions of `nixpkgs` don't have this problem.

## Technical details

Commit d0d905668c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29225
