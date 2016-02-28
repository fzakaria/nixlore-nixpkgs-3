From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildGoPackage: do not remove Go references if allowGoReferences is true
Date: Sun, 28 Feb 2016 05:20:37 +0000
Message-ID: <13533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13533
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`allowGoReference` was only checked for `disallowedReferences` definition, but the fixup of all output binaries removing references to the compiler did not take this setting into account, resulting in a not so allowed Go reference.
###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): Darwin.
- [x] Tested compilation of all pkgs that depend on this change (`goPackages.tools`, the only package using this attribute).
- [x] Tested execution of binary products (tested on [go2nix](https://github.com/kamilchm/go2nix)).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13533
base-commit: bc52fa05080b40a2b60fd1a7ab20d4ea510a3807
