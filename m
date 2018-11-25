From: "plchldr" <plchldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rtl8821a: init at 5.1.5
Date: Sun, 25 Nov 2018 09:32:23 +0000
Message-ID: <51018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51018
X-GitHub-Login: plchldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I needed this driver for my new USB WLAN adapter (rtl8811au).

###### Things done
For this I've merged together
- https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=rtl8821au-dkms-git
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/rtl8812au/default.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/rtl8814au/default.nix
And the result works fine for me.

I guess there's an argument to be made to add a make flag  `CONFIG_RTL8812A=n`, so the resulting module is named "8821a" instead of "8812a" and so doesn't conflict with the better suited driver for this chipset.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51018
base-commit: 1a4bb5adc789a1de71c4fd009252760360a96dec
