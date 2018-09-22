From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] U-Boot: Add Orange Pi Zero Plus2 (H5) build
Date: Sat, 22 Sep 2018 20:34:36 +0000
Message-ID: <47187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47187
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds support for that board.

 * http://www.orangepi.org/OrangePiZeroPlus2/
 * http://linux-sunxi.org/Xunlong_Orange_Pi_Zero_Plus_2

The board is supported by mainline U-Boot, and uses the mainline build. It works right; HDMI starts, can boot the NixOS ARM mainline AArch64 img.

While unrelated to this PR, note that the mainline kernel *currently* has issues starting the HDMI output, so anyone using 4.18.6 mainline kernel on a NixOS image, use a serial device to confirm whether it works or not.

The instructions to flash are as expected from AArch64 allwinner. After using `dd` on the SD card:
```
dd if=u-boot-sunxi-with-spl.bin of=/dev/sdX bs=1024 seek=8
```
And while still directly unrelated to this PR; useful to know that booting from the 8GB internal eMMC works; boot from an SD system, and `dd` the NixOS AArch64 image, and then `dd` the `u-boot` binary using the same command, but substituting for the right `/dev/mmcblk` device.

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - 🆖 macOS
   - ⬜ other Linux distributions
- ⬜ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ✔️ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ✔️ Tested execution of all binary files (usually in `./result/bin/`)
- ⬜ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47187
base-commit: bd13ef5944a01f02006bcd4caafaaeba6a52d323
