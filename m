From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] skype: use clang-built qt4 to fix segfault
Date: Sun, 27 Mar 2016 12:45:04 +0000
Message-ID: <14246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14246
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This is one possible solution to the problem. I'm not sure if I've done everything correctly to force Hydra to build `qt4-clang` only on i686.

Fixes issue #14234, continues #14245 (rebased atop master).

cc @rycee @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14246
base-commit: 1b30674165928d853203e12fdd74afb3c9ea68a9
