From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] raspberrypi-bootloader: allow custom target directory and support 64-bit Raspberry Pi 3
Date: Sun, 23 Sep 2018 21:00:46 +0000
Message-ID: <47250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47250
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR is the collection of changes needed to get my Raspberry Pis to boot in the variety of configurations I use. I needed to be able to generate SD card images for Pi Zeroes that used the RPi bootloader without U-Boot (to support DT overlays), and a Pi 1 using U-Boot. I also needed to support the Raspberry Pi 3 in 64-bit mode w/o U-Boot (again for DT overlays).

###### Things done

I refactored (and renamed) the RPi bootloader builder scripts to be more like the `generic-extlinux-compatible` builder. They now take an argument specifying the target directory, allowing them to be used in `sdImage.populateBootCommands`. For the RPi bootloader builder, I had to change the logic a bit to allow writing a default generation when there were no generations in the system profile (when building an SD card image). The changes to the U-Boot builder should make it possible to use `boot.loader.raspberryPi.uboot` instead of `boot.loader.generic-extlinux-compatible` in the NixOS SD images, but this PR does not do that. See [here](https://github.com/lopsided98/nixos-config/blob/master/machines/AudioRecorder/default.nix) for an example of how I generate SD card images for my Pi Zeroes.

This PR also allows a 64-bit kernel to be booted on the Pi 3 without U-Boot. The problem was that the kernel was written to `/boot/kernel7.img`, while the Pi was looking for `kernel8.img`. This PR causes the kernel to always be written to `kernel.img` and adds a line to `config.txt` explicitly specifying that location. I also had to copy the device trees from the correct location in the 64 bit kernel.

While I was at it, I also added `0` as a allowable value for `boot.loader.raspberryPi.version` which causes the correct U-Boot build to be used. The RPi 1 U-Boot generally works fine on the Zero, so this change isn't that important.

Some possible issues with this PR are that Pi 2 and 3 users will have unused `kernel7.img` files in `/boot`, which will take up the limited space in `/boot` and will have to be deleted manually. Also `/boot/defaultgeneration` is no longer created (because there are now files named `default-{cmdline.txt,init,initrd,kernel,system}` in `/boot/old` which serve the same purpose), but the existing file is not deleted, which might confuse users.

cc @dezgeg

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
GitHub: https://github.com/NixOS/nixpkgs/pull/47250
base-commit: 9b67908e6799aeb1665f6424f2c3df5352d22aa0
