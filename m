From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Build all derivations on Linux, unless specified otherwise
Date: Sun, 30 Oct 2016 09:51:44 +0000
Message-ID: <19990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19990
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have packages dating back to 2010 that never get built or tested. In order to prevent that in the future, I propose we always build packages at least on Linux platform.

This will increase failed builds, but we should go through them and see what's feasible to keep.

If there won't be strong reasons not to do this, I'll make a separate hydra jobset to get the first impression.

PS: Haskell, Python and other will still not get build due to overrides in `pkgs/top-level/release.nix`
PS2: Broken derivation will still not build

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19990
base-commit: 21a5532c573a6e364cf03dff182ce73150c9e504
