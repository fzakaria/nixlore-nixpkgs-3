From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: base-noprelude needs to track the version of base
Date: Mon, 30 Apr 2018 18:46:07 +0000
Message-ID: <39741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39741
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`base-noprelude`](https://hackage.haskell.org/package/base-noprelude) seems to need some sort of special treatment. It depends on a specific version of `base`, since the idea is to mirror `base` precisely, except for the Prelude.

Currently `hackage-packages.nix` contains only the latest version, which means that it works only with the latest GHC. To make it usable with different versions of the compiler, we need each `haskell.packages.ghc*` to have its own version of `base-noprelude` 🤷‍♂️.

(@peti)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39741
