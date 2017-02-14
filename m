From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QuickCheck unable to build due to missing semigroups dependency
Date: Tue, 14 Feb 2017 19:35:40 +0000
Message-ID: <22802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22802
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @peti, after updating `nixpkgs` yesterday (now at 3a0efcc4ca59cc3ebb3676e47b05f05dfbc6c9d2), I have many Haskell packages that are no longer building. The strangest problem is that `QuickCheck` will not build due to a missing dependency:

```
Configuring QuickCheck-2.9.2...
Setup: At least the following dependencies are missing:
semigroups >=0.9
builder for ‘/nix/store/i46kwj03kkla7c59327sh9vh88djci41-QuickCheck-2.9.2.drv’ failed with exit code 1
```

Two things that are odd about this:

1. `semigroups` in `hackage-packages.nix` is set to 0.18, which should satisfy the dependency.

2. Setting `QuickCheck = doJailbreak super.QuickCheck;` as an override in my `config.nix` has no effect on the problem, although it does work for other packages.

This just starting happening within the last day.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22802
