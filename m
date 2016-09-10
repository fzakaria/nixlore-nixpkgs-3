From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Using self prevent aliasing overriden packages
Date: Sat, 10 Sep 2016 13:57:35 +0000
Message-ID: <18483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18483
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes are reverting #14398 as `self.` refers to the `all-packages.nix` set instead of the fix-point including the overriden packages.

Apparently, it seems that people used to rely on aliases as dependencies, and expected that overriding a package (which never got specified) should override all aliases of it. (#18316)

This implies that we would have to find another solution for aliases (#10851) , such that we can do a fix-point on aliases before we use the aliases as dependencies.  Note, aliases are supposed to be at the same evaluation depth as the package that they alias, otherwise the security model would leak unpatched versions of the packages.

I will note, that this revert include additional removal of `self.` from the derivations/arguments of a few packages which are embedded in `all-packages.nix`.  Using `self.` is similar to hard-linking and should be avoided as this would cause extra recompilations.

@domenkozar @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18483
base-commit: bee73d337a05403f860eed5e8ba4a8a2d480f7f4
