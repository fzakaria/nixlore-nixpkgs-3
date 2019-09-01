From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] raspberrypi-bootloader: support new firmware partition concept
Date: Sun, 01 Sep 2019 20:17:26 +0000
Message-ID: <67902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67902
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#62462 places the U-Boot configuration in the SD image's ext4 `NIXOS_ROOT` partition, and only leaves the Raspberry Pi firmware in the FAT `FIRMWARE` partition. This partition is mounted by default at `/boot/firmware`.

The `boot.loader.raspberryPi` was not updated to account for this change, and assumes that the firmware partition is mounted at `/boot` and that both the U-Boot/extlinux config and the firmware files should be placed there.

This PR adds a new option, `boot.loader.raspberryPi.firmwareDir`, which allows the user to specify where the firmware partition is mounted. For backwards compatibility with existing installations, the default value is `/boot`. If using a recent SD card image, it should be set to `/boot/firmware`. At some point, the default should probably be changed.

If `boot.loader.raspberryPi.uboot.enable = false`, kernels are also copied to the `firmwareDir` so they can be directly booted by the Raspberry Pi bootloader.

This PR also changes the definition of the `boot.loader.raspberryPi.firmwareConfig`, making it possible to override the entire contents of `config.txt`, as well as easily retrieve the entire contents of the file from the module system (I use that [here](https://github.com/lopsided98/nixos-config/blob/master/modules/local/machine/raspberry-pi.nix#L35)).

I also removed `enable_uart=1` from the default `config.txt` contents. The comment next to it claims that it used to be necessary for U-Boot to function, but this does not seem to be the case anymore. It seems like a good idea to remove this option, as it locks the VPU frequency to 250 MHz, which may not be desired in many cases. On the other hand, users may notice that the serial console no longer works by default.

I am using this on most of my Raspberry Pis, but they are all configured somewhat differently than an out of the box NixOS install, so I would like to test that an old SD image (from before #62462) can be upgraded after applying this PR and still boot correctly.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67902
base-commit: fdecf8e9eee8cc5bca94f8deff7df73e1776e87e
