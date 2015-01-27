From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-ng: fix naming conflicts between buildDepends and pkgconfigDepends
Date: Tue, 27 Jan 2015 17:55:42 +0000
Message-ID: <6007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6007
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In (the automatically generated) `hackage-packages.nix`, some packages won't build because of improper naming of their dependencies.
For example, the `gio` package is defined as follows:

``` nix
  "gio" = callPackage
    ({ mkDerivation, array, base, bytestring, containers, glib
     , gtk2hs-buildtools, mtl
     }:
     mkDerivation {
       # (...)
       buildDepends = [ array base bytestring containers glib mtl ];
       buildTools = [ gtk2hs-buildtools ];
       pkgconfigDepends = [ glib ];
       # (...)
     }) { inherit (pkgs) glib;};

```

Here, the name `glib` is used in both `pkgconfigDepends` and `buildDepends`, which is wrong since the former expects the C library derivation, while the latter expects the haskell package derivation. I guess the intention was to let `callPackage` look-up the `glib` haskell derivation, but here it is explicitly fed with `pkgs.glib`.
There are multiple other impacted packages, but since fixing the `hackage-packages.nix` generator should fix them all, I won't bother enumerating them :) .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6007
