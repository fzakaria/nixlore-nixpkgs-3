From: "hhm0" <hhm0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rtl8821ce: init at 5.2.5_1.26055.20180108
Date: Sun, 03 Feb 2019 22:10:14 +0000
Message-ID: <55141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55141
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adds driver for rtl8821ce wifi hardware, a common wireless device which is integrated in many laptops.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

In order for the system to automatically use the kernel module (driver), pkgs.linuxPackages.rtl8821ce needs to be added to boot.extraModulePackages (when tested on my machine). Otherwise, and `insmod` command has to be run with the nix store path of the module as an argument, in order to load the driver. Is this normal/how it should be, or is there something else I can do in the nixpkgs package to make the driver load automatically when rtl8821ce hardware is detected, so people won't have to add the package to boot.extraModulePackages in order to use the hardware on their machine?

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55141
base-commit: ed5ec8b375e6a2b254c6110ff5124b3a95e019d7
