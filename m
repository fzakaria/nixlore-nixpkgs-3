From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: add option to skip flags for native optimizations
Date: Tue, 15 Mar 2016 20:24:04 +0000
Message-ID: <13941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13941
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This adds filtering of `-mwhatever=native` compiler options in NixOS. Previously it was done ad-hoc by package maintainers. Tested together with #13907 by building and running `higan` (a random package with broad enough dependencies and `-march=native`). Also removed all previous custom fixes for this across the tree.

Fixes issue #13662.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13941
base-commit: 89693e71b9c89b348ef2173180c4965c0e7d8357
