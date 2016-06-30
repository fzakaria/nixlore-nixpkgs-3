From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zerotierone: 1.1.4 -> 1.1.6
Date: Thu, 30 Jun 2016 01:48:15 +0000
Message-ID: <16613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16613
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bump to 1.1.6

There is currently one major breaking issue with 1.1.4 which has since been fixed in 1.1.6:
https://github.com/zerotier/ZeroTierOne/issues/336
this was fixed in this commit:
https://github.com/zerotier/ZeroTierOne/commit/039790cf267cb67a5130fb82caf97998d8b0959e

Building the manpages is a bit more complicated because it would depend on "ronn" or "marked-man", neither of which are currently packaged for nixpkgs.
See https://github.com/zerotier/ZeroTierOne/blob/master/doc/build.sh

CC @sjmackenzie @zimbatm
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16613
base-commit: 156105c489f52695492c407b0c0ae606883d27c0
