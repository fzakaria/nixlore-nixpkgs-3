From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Infinality: update fontconfig-ultimate, add cairo patches
Date: Fri, 19 Aug 2016 10:51:51 +0000
Message-ID: <17846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17846
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This updates fontconfig-ultimate patches and moves to new presets. Our old preset file was obsolete for some time, and new presets are hardcoded into freetype with Infinality patches. This update accomodates for that, removing our presets and instead allowing user to choose one of the new ones. If user wishes, he or she can override the preset with environment variables.

This also adds cairo infinality patches.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This branch is for review only; I indend to merge [this branch](https://github.com/abbradar/nixpkgs/tree/font-updates) instead, which also includes #16730 and will include #17770 later. It needs combined testing before we can merge.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17846
base-commit: 081ac25dc67183443a1c25a473090b491aff703f
