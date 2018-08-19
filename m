From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Sun, 19 Aug 2018 18:24:02 +0000
Message-ID: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add configs listed under the fine-tune subdirectory to the grub menu.
Use specified configuration name for the entry if available.

###### Motivation for this change

I need to switch between slightly different NixOS configurations at Work and Home. Nixos child configuration is perfect for this except I cannot choose the configurations from the boot menu. Child configurations showing up in the grub menu seems to have been disabled in the commit f07f221. I have ported the changes for handling child configurations from bash to perl.

This PR also includes a test `nixos/tests/installer-child.nix` to verify the functionality.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

###### Related PR's

1. How to show configs from `nested.clone` in the grub menu #44495
2. roaming laptop: network proxy configuration #27535

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45345
base-commit: ab3e932325a674883c2a3e15447194a05ed6c449
