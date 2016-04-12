From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ogre: don't build with nvigia-cg and samples by default, add flags
Date: Tue, 12 Apr 2016 00:17:04 +0000
Message-ID: <14611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14611
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This should make `ogre` free by default, allowing us to build it and all dependent packages on Hydra. I've run `nox-review` and even built `gazebo` (but haven't run) -- haven't noticed any breakage.

cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14611
base-commit: 36a8c35461f3ff71d094e8d1185be9eb859f637d
