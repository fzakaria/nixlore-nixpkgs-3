From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overriding (Haskell) packages repeatedly is surprising and non-modular
Date: Thu, 18 May 2017 11:34:45 +0000
Message-ID: <25887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25887
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `.override` attribute doesn't allow you to repeatedly override the set of Haskell packages. This means it's impossible to compose multiple overlays that change the Haskell package set.

### Steps to reproduce

The following Nix expression fails to evaluate:
```nix
let hs-0 = (import <nixpkgs> {}).haskellPackages;
    hs-1 = hs-0.override { overrides = self: super: { x = 42; }; };
    hs-2 = hs-1.override { overrides = self: super: { y = super.x; }; };
in hs-2.y
```
```
error: attribute ‘x’ missing, at (string):3:59
```
But this is surpring, because:
```nix
let hs-0 = (import <nixpkgs> {}).haskellPackages;
    hs-1 = hs-0.override { overrides = self: super: { x = 42; }; };
in hs-1.x
```
evaluates to `42` as expected. The problem is `overrides` only looks at the initial result. Further `overrides` does not update what `overrides` begins with.

This issue is probably not limited to Haskell packaging.

## Importance

The new overlays system means that one would expect it to be possible to combine multiple Haskell overlays. I wanted to have an overlay that contained some build fixes & unreleased (but public) Haskell libraries, and another overlay that contained company internal projects. This isn't possible, because as shown above - these overlays don't compose.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25887
