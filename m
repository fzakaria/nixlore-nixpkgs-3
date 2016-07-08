From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Allow setting fonts and keymaps early in initrd
Date: Fri, 08 Jul 2016 17:51:12 +0000
Message-ID: <16801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16801
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1. User may want a custom keymap while entering LUKS passphrase;
2. In certain situations, i.e. Plymouth in KMS mode (when display driver module is included in initrd) we can't set those later.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Notice that this uses several commits that are in staging already but not yet in master. They are not mass-rebuildy by theirselves but we should wait till staging is merged to have consistent git history.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16801
base-commit: 7921e6873480070cc42696091884361d2ebb647b
