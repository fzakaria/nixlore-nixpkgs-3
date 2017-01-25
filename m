From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: fix amazonka package suite dependencies
Date: Wed, 25 Jan 2017 19:02:29 +0000
Message-ID: <22143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22143
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The many `amazonka*_1_4_5` packages depend on `amazonka*` 1.4.3 packages, but they should be depending on other `amazonka*_1_4_5` packages instead. The "amazonka package suite", if you will, is versioned as a whole, and it's expected that versions `1.4.5.*` of the `amazonka-*` packages are used everywhere when using the "amazonka package suite 1.4.5".

We currently have this in `hackage-packages.nix`, for example:

```nix
  "amazonka-autoscaling_1_4_5" = callPackage
    ({ amazonka-core, amazonka-test, ...  # some other unrelated dependencies
     }:
     mkDerivation { ...
```

Yet, the `amazonka-core` and `amazonka-test` in in that very same package set refer to version `1.4.3` of these packages, not `1.4.5` as expected. So, cabal dependency resolution fails. Ideally, we should have this instead:


```nix
  "amazonka-autoscaling_1_4_5" = callPackage
    ({ amazonka-core_1_4_5, amazonka-test_1_4_5, ...  # some other unrelated dependencies
     }:
     mkDerivation { ...
```

My question is: Where and how to fix this so that the fix is preserved across future automatically generated `hackage-package.nix`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22143
