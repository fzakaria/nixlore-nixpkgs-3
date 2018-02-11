From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rtl8812au: 4.3.20 -> 5.2.20_25672.20171213
Date: Sun, 11 Feb 2018 02:17:35 +0000
Message-ID: <34827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34827
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update rtl8812au to latest version.

I noticed the previous version did not build with 4.15 kernels. The [Grawp/rtl8812au_rtl8821au](https://github.com/Grawp/rtl8812au_rtl8821au) repo is no longer being maintained, so I've switched to the repo found from AUR: https://aur.archlinux.org/packages/rtl8812au-dkms-git/

Realtek's changelog: (which is where I got the more precise version string)
https://github.com/zebulon2/rtl8812au-driver-5.2.20/blob/master/Realtek_Changelog.txt
Note also that this latest version includes a fix for KRACK attacks.

I've tested this with my own TP-LINK AC1200 USB wifi adapter on 4.15 and it seems to be working fine. `nox-review` also ensures this builds against all the other kernel versions currently in nixpkgs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34827
base-commit: 55c06e9a7811b13080a4769573cd0d85a3191b66
