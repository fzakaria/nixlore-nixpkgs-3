From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maim: 3.4.46 -> 3.4.47
Date: Sun, 24 Apr 2016 17:08:16 +0000
Message-ID: <14954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14954
X-GitHub-Login: mbakke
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

Removed `cppcheck` as it does not appear to use that. Should look into porting `unitTests.sh` (https://github.com/naelstrof/maim/blob/master/unitTests.sh) to a proper NixOS test at some point.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14954
base-commit: 75b0478ebd798ca3ad1b60aa8ce0814aee48a046
