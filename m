From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] warzone2100: 3.1.1 -> 3.1.5
Date: Sun, 17 Apr 2016 17:27:06 +0000
Message-ID: <14779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14779
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Added the optional dependency on perl which is needed for autogeneration of some sources

When I tried building without setting withVideos, it downloaded the videos anyways, so I added optionalString to sequences_src. Not sure if correct.

I didn't test withVideos yet.

maintainer cc @astsmtl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14779
base-commit: 38c5319fd8a9c01ef70d27bc98970bdc230451cc
