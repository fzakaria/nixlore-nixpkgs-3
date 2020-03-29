From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darcs is broken, so packages relying on `fetchdarcs` cannot be fetched
Date: Sun, 29 Mar 2020 22:22:57 +0000
Message-ID: <83718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83718
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Package ‘darcs-2.14.2’ in /home/bhipple/src/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:64807 is marked as broken, refusing to evaluate.
```

This impacts any fixed-output derivation using `fetchdarcs` that is not already in the binary cache.

Packages relying on `fetchdarcs` should be inspected to make sure that the canonical source location still actually uses `darcs` in the first place; many of them have migrated to GitHub or similar places over the years.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83718
