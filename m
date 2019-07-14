From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] hplip: update version to 3.19.6, fix `hpcups` segfault, enable udev rule file
Date: Sun, 14 Jul 2019 08:03:43 +0000
Message-ID: <64722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64722
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* Regular update 3.19.1 -> 3.19.6 .
* Segfaults hound `hpcups` since 3.18.7. Add a patch to cure those.
* Uploading firmware to certain printers requires a udev rule file that was previously deleted in the WithPlugin version of the package. The pull request reinstates that rule file and improves the script that patches paths in the file.
* Expand package metadata with download URL.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)): *no tests available*
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`: *no depending packages*
- [x] Tested execution of all binary files (usually in `./result/bin/`): *see note below*
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after): *new version adds 770KiB to package size*
- [x] Ensured that relevant documentation is up to date: *none*
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

* Most binaries are just python script wrappers. Most scripts fail due to missing GUI support or other reasons. This, however, is not due to this pull request.
* The pull request was tested with HP LaserJet 1000, connected via USB. Uploading firmware works, triggered by udev. Printing works, with `hpcups` in the filter chain. Tests have been performed with `hplipWithPlugin_3_16_11`, `hplipWithPlugin_3_18_5`, and with `hplipWithPlugin`.
* CC maintainer @ttuegel, and @jgeerds for 3.18.5
* @ttuegel: You removed the udev rule file from the WithPlugin version with commit 8ffd6af27e6dfae0a3b4d77db03409f62c5b8d98 ("don't use udev rules to change device owner").  Is this (still) an issue?  If it is, I can try to patch away the offending lines in the rule file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64722
base-commit: c610eb460bd8a927c31388eeb079d644b88d6386
