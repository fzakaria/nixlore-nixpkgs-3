From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnucash: restore version 2.4
Date: Tue, 08 May 2018 15:32:28 +0000
Message-ID: <40176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40176
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Pull request #39616 upgrades the default gnucash version from 2.4 to 3.1. Skipping major releases (in this case 2.6) is a problem for gnucash. See [here](https://github.com/NixOS/nixpkgs/pull/39616#issuecomment-387423257).

This change restores gnucash 2.4 as the attribute `gnucash24`, leaving 3.1 as the default. It doesn't solve the upgrade path problem, since getting gnucash 2.6 working is necessary to upgrade from 2.4 to 3.1. But users need to be given the chance to upgrade their data files before removing gnucash 2.4.

Note: `2.4.nix` is just a copy of the original `default.nix`; Prior to 3.1 being added and becoming the default.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- ~[ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- ~[ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40176
base-commit: f22bfb38c6d7fbb3f866ba0860d04e1b34c6f35d
