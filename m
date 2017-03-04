From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add docFn to lib, to automatically generate documentation for lib functions
Date: Sat, 04 Mar 2017 22:38:32 +0000
Message-ID: <23505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables generating documentation about the lib.* functions automatically, and opens doors to a poor mans auto-complete of the standard library functions.

###### Motivation for this change

Currently it's pretty hard to find out which library functions exist. You have to manually scroll, or grep through the files in `lib`.

As a proof of concept, I've moved some of the functions in `lib/strings.nix` to use this `docFn` function. 
The resulting manual build can be seen [here](https://maarten-hoogendoorn.nl/public-uploads/nix/nix-manual-document-lib-functions/manual.html#chap-lib-functions).

###### Implementation
It shows the top level functions made available in `lib` and the functions that are scoped in a sub attrset (e.g. `lib.strings.y`) in two different places. The first will be more commonly used than the latter.

###### Discussion
- These library functions are used everywhere. This PR is implemented with functors, which might be to slow.
- As an alternative, if this proves to be too slow, we could look into adding doc comments to Nix, that will be parsed and made inspectable just like `builtins.functionArgs` is today. (see [the partial implementation](https://github.com/moretea/nix/commit/2b14b2b253d129bdf4cd53cb3d30642d87e2762f))

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23505
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
