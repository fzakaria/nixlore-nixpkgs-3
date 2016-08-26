From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3.5-jupyter: Fix build issue #17902
Date: Fri, 26 Aug 2016 23:55:47 +0000
Message-ID: <18025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18025
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This fixes the python3.5-jupyter build issue #17902. 
###### Details

A few modules needed fixing for this:
- The pygobject3 package needed `which` and `ncurses` on darwin. (On darwin pygobject3 needs to find the libraries python3.5 was built with, in our case `ncurses`).
- The pygobject3 package build script was confused because `python3.5-config --ldflags` contained `-Wl,-stack_size,1000000`, which upstream uses so some deep recursions in their unit tests work. However the `python3.rb` Formula on homebrew ignores this flag and `doCheck` is not set to true anyway, so we follow the same approach and compile python3.5 without the stack_size flag.
- pyqt4 needs the target platform `unsupported/macx-clang-libc++` in two phases: first the bootstrapping phase where qt stuff is found and second the build phase.
###### Things done
- [ ] Tested using sandboxing ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS, or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18025
base-commit: 4dfafbc0c3d1d7b418c8b3a097c7d2cded3e241e
