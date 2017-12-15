From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] airspy: fix installation of udev rules for USB access
Date: Fri, 15 Dec 2017 18:34:28 +0000
Message-ID: <32719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32719
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Integration of the SDR driver with NixOS. Ordinary users require permissions via udev to directly access
USB devices. This change installs the udev rules in the output path of the package and allows
everyone in the 'plugdev' group to gain access to this type of device. This behavior is analog
to other SDR drivers (e.g. hackrf, RTLSDR).
Its udev rules can now be included system wide by adding the package to 'services.udev.packages' in the NixOS configuration.

###### Things done

Tested in a virtualbox with a minimal configuration.nix and a AirSpy R2 device
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32719
base-commit: 5687f61b1984edc13e9a6427d9185747e7a540d4
