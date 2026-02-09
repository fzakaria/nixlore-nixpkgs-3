From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/installer/cd-dvd/iso-image: Allow booting on CHRP-like machines
Date: Mon, 09 Feb 2026 19:19:50 +0000
Message-ID: <488831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488831
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260209191950.KyBsyjOpKOdlgwR4dxMTn1scvax2HP3jpj28GjaVCws@z>

Meaning machines implementing the CHRP standard (i.e. IBM pSeries machines), and Apple New World ROM Macs (i.e. Apple Power Mac G5). Apple collaborated on the CHRP standard, and their firmware is IEEE-1275 Open Firmware like on IBM CHRP machines, but they chose a slightly different way of marking bootable media & passing boot details to the firmware. I will be referring to the latter as "tbxi", after the special HFS bootinfo file blessing needed for their open firmware to look up the default boot entry on a disk (Open Firmware command: `boot ud:,\\:tbxi`), and for the multiboot menu to recognise & display a boot entry (see picture below).

Materials for reading up on this:

- PowerPC™ Microprocessor Common Hardware Reference Platform (CHRP™) System bindings to: IEEE Std 1275-1994 Standard for Boot (Initialization, Configuration) Firmware
  https://www.openfirmware.org/1275/bindings/chrp/
  CHRP <-> Open Firmware (IEEE-1275) interop stuff. Relevant parts are:
  - 3.1.2. CHRP Multiboot
    (what is needed to detect a bootable OS)
  - 3.1.5. Standard Locations for *Bootinfo Objects*
    (where does the information need to be on the device, on any supported disk formats)
  - 3.1.6. Bootinfo Objects
    (what information is needed, how does it need to be formatted, example files from IBM AIX)
  - 11.1.2. Open Method Algorithm
    (pseudo-algorithm for firmware command to open a disk, lists supported disk formats)
    - 11.1.2.3. `CHECK_FOR_ISO_9660` procedure
      (ISO 9660 format must be recognised, so our regular disk format *would* maybe work for non-Apple CHRP stuff?)
    - 11.1.2.5. `CHECK_FOR_MAC_DISK` procedure
      (Apple Partition Map format must be supported, which New World ROM Macs require for convenient integration into the graphical boot picker. that's why we turn the disk into an APM/ISO9660 hybrid via flags to `xorriso`.)
- Nothing official for Apple-specific stuff I think? TODO search more…

---

https://github.com/user-attachments/assets/c855a03c-ce86-471e-afa1-62252b0f3d5c

~~Must be built on powerpc64-linux, cross is blocked by at least:~~

- ~~https://github.com/NixOS/nixpkgs/issues/473862~~

(Likely) Needs:
- https://github.com/NixOS/nixpkgs/pull/456839
- ~~https://github.com/NixOS/nixpkgs/pull/486572~~

WIP.

- Does building this via cross work? Haven't attempted it in awhile, and building natively on a New World ROM Mac takes a good amount of time…
- The default image displayed in the multiboot selector on CHRP & tbxi scripts is the GNU logo, as it is what GRUB generates in the bootinfo files. I'm not aware of distros messing around too much with this, so multiple boot entries on the same system will have the same image (at least on tbxi machines, the contents of the `DESCRIPTION` and `OS-NAME` bootinfo tags do not get displayed in the multiboot menu).
  ~~https://github.com/OPNA2608/netpbm2osbadgeicons~~ https://codeberg.org/OPNA2608/netpbm2osbadgeicons is a custom tool I hacked together for customising the image displayed on my tbxi machine, so I can differentiate it from my Debian system (see image above). It's not *necessary*, but I hope that it is basic enough to be acceptable. If this customisation is deemed too much, that's also fine.
  - Due to am endianness bug in `imagemagick`, the nix flake svg -> ppm conversion involves using `rsvg-convert` from `librsvg`. Upstream bug has been fixed, need to simplify this again to just `imagemagick`.
- The CHRP bootinfo is mostly copied from GRUB. Would like to eventually generate both the CHRP `bootinfo.txt` and the tbxi `BootX` file from an attrset with format-specific adjustments made to it (different SGML tags & formats used for the boot menu icon, different tag capitalisation requirements).
- Would like to rip some changes that cause rebuilds on other ISO targets out into an initial PR, then adjust this one so it's 0 rebuilds for all our existing installers.
  - A first cleanup of some stuff: #567389
- Does an ISO 9660 image suffice for CHRP booting? Documentation implies that it should work, as long as the `bootinfo.txt` information is there…

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] powerpc64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488831
base-commit: b923e73e40b333444fe7393cce60fad0e169aa2c
