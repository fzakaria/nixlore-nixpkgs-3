From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] installer: Adds AArch64 UEFI installer support. (Work towards SBBR and EBBR support)
Date: Sun, 02 Dec 2018 16:26:33 +0000
Message-ID: <51397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51397
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Eventually make NixOS work with [SBBR](http://infocenter.arm.com/help/topic/com.arm.doc.den0044c/index.html) and [EBBR](https://github.com/ARM-software/ebbr) compliant platforms.

A good first step for distros is to provide a UEFI-bootable image for ARM.

This PR makes the build process for the installer image work for AArch64.

###### Testing on real-world hardware

You will need an AArch64 machine which can UEFI boot. This is not as onerous as one could think. Mainline u-boot has the ability to boot UEFI-based images (this is an exercise left to the reader).

One of the most popuplar SBC, the Raspberry Pi, in its third major revision, the **Raspberry Pi 3B**, can boot Tiano Core, which is a reference UEFI implementation, using `@`andreiw's [64-bit Tiano Core UEFI for the Raspberry Pi 3](https://github.com/andreiw/RaspberryPiPkg). This is one of the way I have verified the work.

First, pick an SD card you wan to use as your UEFI firmware, it can be really small, it only needs to fit the Tiano Core build. Format one FAT32 partition on it, name it as you want, I chose `$TIANOCORE$` to make sure I don't accidentally use it. Copy the contents of one of the pre-built Tiano Core builds (found under `Binary/prebuilt/*/RELEASE`) to the root of the FAT32 partition. Eject your SD card and put it in the Raspberry Pi. Ensure it boots to Tiano Core (it should show up a gigantic raspberry with a countdown timer, it will eventually boot the UEFI shell).

Then, burn the AArch64 iso as you would the normal x86_64 iso, (a simple `dd`). Plug that USB drive to the Raspberry Pi, boot it, it should automatically continue to GRUB. For the graphical console to work on the Raspberry Pi, you will need to add `cma=32M` to the command line (press `e`  to edit an entry, `CTRL+X` to boot it.) This PR does not touch the kernel parameters as they are a board-specific quirk.

> **NOTE**: it's possible that the graphical console may fail late in stage-2, before being given control of the system. This is related to the mainline kernel's vc4 modesetting driver not liking it when the Raspberry Pi's own firmware writes to the buffer (probably wrongly oversimplified explanation). If you get some weirdness there (mainly, being shown older boot messages), it's *not* this PR's fault. Things to try: (1) have a powerful enough, and properly rated power supply (2) add `avoid_warnings=1` to the Raspberry Pi's config.txt. It is possible, most times, to recover by switching back and forth between VTs, so CTRL+ALT+F2 followed by CTRL+ALT+F1 may recover it.

###### Related testing

A bad rough draft of this implementation was [tested](https://logs.nix.samueldr.com/nixos-aarch64/2018-11-21#1739705) by @nbp on a [SoftIron Overdrive 1000](https://softiron.com/development-tools/overdrive-1000/). I would like it if @nbp could test this cleaned-up build. (It should be 99% equivalent.)

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - ⬜ macOS
   - ⬜ other Linux distributions
- ⬜ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ⬜ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ✔️ Tested execution of all binary files (usually in `./result/bin/`)
- 🆖 Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Assured whether relevant documentation is up to date
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @dezgeg (arm and aarch64 knowledgeable)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51397
base-commit: 47f008676fe3b77b9c8edda54db621a0dc16dd8e
