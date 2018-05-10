From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Cleanup of HandBrake related patches
Date: Thu, 10 May 2018 08:49:55 +0000
Message-ID: <40280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40280
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
 
HandBrake upstream has it own ways. And created a set of own patches to many libraries because of different reasons.

Knowing that HandBrake is a project that needs special packaging treatment I became a maintainer of HandBrake package.

This PR is continuation of process of normalization of a package. This changes derived from https://github.com/NixOS/nixpkgs/pull/39512#discussion_r184310723).

More work and discussions on this HandBrake normalization in previous PRs: #38809, #38811, #39117, #39512.

I made a check of our upstream for currently present HB patches in it. And I checked every patch in HandBrake upstream. And checked if patches implemented in our upstream are still relevant to HandBrake upstream. And today this patches are no longer used in HandBrake upstream.
 
All patches I found can and should be removed, as they are no longer needed.

As patches had altered dependency packages directly, this should solve many side effects.
And would trigger a big rebuild to remove those side effects.

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40280
base-commit: 19ac1d7fd62b500326c2a1bad15b9e2fd7cb082c
