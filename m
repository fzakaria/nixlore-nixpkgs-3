From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Difference between `nix-shell -A sthg` and `nix-shell shell.nix`
Date: Thu, 25 Aug 2016 09:19:26 +0000
Message-ID: <17984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17984
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run `nix-shell '<nixpkgs>' -A haskell.compiler.ghc801`
the dependencies are downloaded like they should and everything goes OK.

However, if I make this simple `shell.nix` which should do the same:
```
let p = import <nixpkgs> {};
in p.haskell.packages.ghc801
```
and then run `nix-shell ./shell.nix` then it fails with:
```
error: assertion failed at /nix/store/175hf0qc88288pmdgfnr90r76nj465vi-nixpkgs-16.09pre88945.5120af0/nixpkgs/pkgs/os-specific/darwin/apple-source-releases/CF/default.nix:4:1
(use ‘--show-trace’ to show detailed location information)
```
and I had to add `allowBroken = true` to my `.nixpkgs/config.nix` to see that, or else in the second case it just goes:
```
error: Package ‘Elm-0.13’ in ‘/nix/store/175hf0qc88288pmdgfnr90r76nj465vi-nixpkgs-16.09pre88945.5120af0/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:4632’ is marked as broken, refusing to evaluate.
```
## Technical details
- System: Ubuntu 15.10
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre88945.5120af0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17984
