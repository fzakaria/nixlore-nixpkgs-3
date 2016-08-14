From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fcitx-engines.table-other: fix build for cmake 3.6
Date: Sun, 14 Aug 2016 12:11:25 +0000
Message-ID: <17729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17729
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The package broke due to the cmake 3.6 update.
[Hydra build](https://hydra.nixos.org/build/38451512) - [error log](https://hydra.nixos.org/build/38451512/log/tail-reload)
#17721 successor
#17721 failed because upstream patch was amended, making the patch hash to change. Also, after the changes, the amended patch diverged too much so we cannot use it as it is.

This bring a custom patch to fix the build until a new `table-other` version is released.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17729
base-commit: a34cc59605a20cc141ab564d8535da61fb0c1d60
