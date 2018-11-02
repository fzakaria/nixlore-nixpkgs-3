From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] raspberrypiWirelessFirmware: 2018-05-30 -> 2018-08-20
Date: Fri, 02 Nov 2018 02:49:58 +0000
Message-ID: <49628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49628
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update the Raspberry Pi wireless firmware to the latest version. This update apparently fixes some issues with simultaneous usage of Bluetooth and wifi.

###### Things done

I switch from unpacking the debian packages to using the upstream repos. When I first made this package, I didn't realize that [RPi-Distro](https://github.com/RPi-Distro) was an official Raspberry Pi account. The downside of this is that we have to download the entire linux-firmware repo when we only need a few files, but I felt this was cleaner than using the debian packages.

Wifi still works correctly with this update on my Raspberry Pi 3.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49628
base-commit: c246b5283c6805a1e3d222fb9271301a72451150
