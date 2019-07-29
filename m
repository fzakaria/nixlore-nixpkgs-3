From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] devilutionx: init at unstable-2019-07-28
Date: Mon, 29 Jul 2019 19:40:06 +0000
Message-ID: <65567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65567
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds [DevilutionX](https://github.com/diasurgical/devilutionX), a build of Diablo game from 1996 for modern operating systems.

To make it run, a file with original data from the game (`diabdat.mpq`) must be placed in `~/.local/share/diasurgical/devilution`. In future releases of DevilutionX, this is planned to be configurable. We could make it a parameter as well when possible.

This PR builds a recent master commit, because since the last release (0.4.0) there have been a lot of improvements for 64 bit build. I've managed to build and run the game on a 64 bit NixOs and play it quite well.

As soon a next version is released, I plan to keep DevilutionX track the official releases.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65567
base-commit: 19180dfd5b6fcd50d84922438c7bf646e0fcb4ac
