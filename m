From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] armv7l-linux: add a beagleboard.org kernel + platform.
Date: Wed, 01 Nov 2017 21:59:36 +0000
Message-ID: <31110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31110
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

/cc @dezgeg

beagleboard.org maintains a kernel fork for its armv7l-based BeagleBone platforms, maintained by @RobertCNelson. The fork adds support for BeagleBone-specific pinmuxes, DTSes, etc., and does a good job of tracking upstream.

I have been using kernels built from this kernel tree with NixOS on a BeagleBone Black for the past 5 months with great success. The device has maintained 100% uptime in an outdoor environment, running several services that read and write GPIO pins.

(Note: Robert maintains several kernel versions in this fork. I have only tested the 4.9 version, so that is the version used by this derivation.)

###### Things done

This patch adds a derivation for the beagleboard.org kernel; and a new variant of the existing `beaglebone` platform which uses the `bb.org_defconfig` defconfig from the kernel fork.

Alternatively, you could drop the new platform and simply modify the existing `beaglebone` platform to use this defconfig.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/31110
base-commit: 29798e84a6fae4f60006c7e3dbe65eec2f79795d
