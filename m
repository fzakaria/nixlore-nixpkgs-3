From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cataclysm-dda-git: init at 2017-07-12
Date: Sun, 03 Jul 2016 21:01:09 +0000
Message-ID: <16683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16683
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Cataclysm dda hasn't done a release in like a billion years and I want a up to date game.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is very similar to the current default.nix (differences are enabling parallel building and changing the wrapper datadir path), so maybe a single file with a version argument might be better here? Not sure what's the recommended way to do it.

Should we use LTO? https://github.com/CleverRaven/Cataclysm-DDA/blob/master/COMPILING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16683
base-commit: 9e72b32579d7502358751f046e531b7c779f78a3
