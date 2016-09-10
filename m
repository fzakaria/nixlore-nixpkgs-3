From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Move to explicit gtk2 and gtk3 choice
Date: Sat, 10 Sep 2016 21:36:15 +0000
Message-ID: <18498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18498
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

GTK3 is the recommended version of GTK library right now and GTK2 is in maintenance-mode. Usually an alias points to the latest version of a package, though there are some notable exceptions in the tree, such as GTK, Python and several others. This proposal is in the spirit of current work of moving to Python 3 by default (#18185).
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is work in progress; many packages are still in the need of change. It would be good to have some feedback on whether we want this before moving further, also any help with fixing all references is much appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18498
base-commit: 30107249b1a5681771591cd65aa4f1c98f4cb023
