From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] new package: evilwm-1.1.1
Date: Tue, 19 Jul 2016 12:48:10 +0000
Message-ID: <17104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17104
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To have a nice window manager in the packages.
It has no decorations, is fully keyboard-driven, and yet doesn't pretend to be tiling.
Just a simple tool to easily move windows around, without unnecessary complications.
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

It's pretty much isolated thing, the risk of the lack of such an extensive testing must be minimal.
Did `nix-env --file nixpkgs/ --install evilwm`, and the only binary is running.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17104
base-commit: 838781ce8a2dc1f62689f2840ce45812862443a5
