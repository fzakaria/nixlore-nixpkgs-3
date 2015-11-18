From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] WIP: Refactor fixpoints and overriding in all-packages
Date: Wed, 18 Nov 2015 03:40:01 +0000
Message-ID: <11110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11110
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whatever was there before I found...confusing. I'm not sure this is better, but at least I find it much clearer: `pkgsFun` no longer ties any knots, `overridePackages` on the other hand does _all_ the knot tying, even if the user doesn't use have any overrides.

Potential highlights, if I understand things correctly:
- This brings `overridePackages` more in line with our other functions following the `self: super: ...` pattern. `Super` is now only shallowly un-overridden, by which I mean this:

``` nix
let super = defaults self; self = super // overrides self super; in self
```

vs 

``` nix
let super = defaults super; self = super // overrides self super; in self
```
- `self` bound in `pkgFun` and `with`'d, and `pkgs` bound in the outermost let and returned, were not obviously the same thing, yet used seemingly interchangeably in the body of `pkgFun`. `self` has been renamed to `pkgs` to shadow the other, and remove this potential source of inconsistency.
- `applyGlobalOverrides` and `overridePackages` were awkwardly similar, but the former is now removed.

My biggest concern is I accidentally introduced a new level of stdenv bootstrapping, if pkg overrides effect the stdenv. But if so, I am confused why this wasn't already necessary and suspect it only appeared that way due to bugs in the old code.

If this is accepted, I propose trying to make `all-packages.nix` just contain `pkgFun` (anonymous, of course), and move the rest to a new `top-level/default.nix` 

I _highly_ recommend going looking at the diff commit by commit first.

CC @Lethalman this is an outgrowth of the concerns I voiced on IRC.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11110
base-commit: 2b694c237b5a19594774420a6929a9470ad81a28
