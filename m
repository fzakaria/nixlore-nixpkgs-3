From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teensyduino: 1.40 -> 1.45
Date: Wed, 06 Mar 2019 07:45:13 +0000
Message-ID: <56936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56936
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
On my system, teensyduino cannot build due to #33147

This resolves the issue by using jars from the officially distributed arduino package to get past the file size checks.
I also upgrade teensyduino to version 1.45, which removes the need to simulate clicks in an X server to perform the install.
Additionally, I add a variable to parameterize the teensyduino version.

These changes are more-or-less in line with that the Arch Linux [PKGBUILD](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=teensyduino) does, though their version relies purely on the distributed Arduino package, and does not build it from source.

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
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56936
base-commit: 68be6bbc31351a4cf5b6431d746dc390ed29c16c
