From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] altcoins.mist: init at 0.10.0
Date: Mon, 09 Apr 2018 21:46:11 +0000
Message-ID: <38661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38661
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Having an available package for the Ethereum Mist browser.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

At first I attempted to package it using node2nix, however ran into some issues. Currently, it is using the binary releases, patching the ELF, but it still needs to run inside an FHS user env because the program attempts to download the `geth` binary to the home directory, which is linked to the standard `/usr/lib` paths. Specifying a geth binary is currently not working [[1]] [[2]].

I've tested it on my system running 18.03 with Gnome 3.

It should be possible to add a Mac build as well, but I do not have a Mac available to test and so did not.

I did not add myself as a maintainer because I'm not sure if I'll be able to maintain it going forward. Please let me know how to proceed, if I should add it anyway or if someone else is interested in adopting it.

[1]: https://github.com/ethereum/mist/issues/3077
[2]: https://github.com/ethereum/mist/issues/3078

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38661
base-commit: 7d2e232208eee12f32936f4ef827d16fc44f1fba
