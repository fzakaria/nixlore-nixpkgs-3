From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox-image module: add virtualBoxImage
Date: Mon, 08 Aug 2016 02:47:27 +0000
Message-ID: <17587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17587
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This should help generate virtualbox images for NixOps again.

Related bug report https://github.com/NixOS/nixops/issues/473
NixOps [image generation script](https://github.com/NixOS/nixops/blob/master/maintainers/build-virtualbox-image.sh)

Making a dedicated derivation for the vdi is motivated by https://github.com/NixOS/nixpkgs/commit/5cc7bcda3023b01bd926eccd0c5f095a050c5ab0, so the OVA derivation doesn't reach the hydra-queue-runner's size limit of 2 GiB.

cc @edolstra @domenkozar 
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
GitHub: https://github.com/NixOS/nixpkgs/pull/17587
base-commit: 1a64734bc6e05a6728709be5bbacae713d5b24f3
