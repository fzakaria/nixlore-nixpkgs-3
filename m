From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub2: 2.14 -> 2.16
Date: Tue, 13 Oct 2026 13:41:57 +0000
Message-ID: <567181.c6146911380@nixpkgs.nixlore.dev>
In-Reply-To: <567181@nixpkgs.nixlore.dev>
References: <567181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567181#issuecomment-6146911380
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013134157.Y57cQ0hFwgR1wwY1K3JhXO-4pUD-B2mM27TtumO-5uU@z>

Installer ISO with `grub2_ieee1275` (WIP stuff) boots fine from DVD on powerpc64-linux.

---

> [ofborg] test grub installer.simple installer.simpleUefiGrub installer.simpleUefiGrubSpecialisation installer.fullDiskEncryption os-prober bootspec.grub bootspec.legacy-boot nixos-rebuild-install-bootloader boot.uefiCdrom boot.uefiUsb boot.biosCdrom boot.biosUsb installer.separateBoot installer.separateBootFat installer.separateBootZfs installer.zfsroot installer.lvm installer.btrfsSubvols installer.swraid installer.bcache installer.bcachefsSimple installer.simpleLabels installer.simpleProvided installer.encryptedFSWithKeyfile

You're asking for *alot* from a service that is notoriously overloaded. I have the compute to chow through these, but the closures for all of them eat up more combined disk space than I have available at any moment. ~~I'll see if I can get through these in smaller chunks…~~ Built everything except `nixosTests.nixos-rebuild-install-bootloader`, that one eats dozens of GB to build the disk image…

(if *all* of them are truly worth checking, please add them to `passthru.tests` so everyone knows what to check)

For now, here's a `nixpkgs-review` (+ custom tooling for `passthru.tests` running) of the bump manually applied onto `master` (too much in `staging`), with #573302 and the earlier change request applied:

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `6d4bd7cca871bf6b41a3b81a85e19ad527de4c96`

---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

- calamares
- calamares-nixos
- grub2 (grub2_light)
- grub2_efi
- grub2_ieee1275
- grub2_pvgrub_image
- grub2_pvhgrub_image
- grub2_xen
- grub2_xen_pvh
- os-prober
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- timeshift
- woeusb
- woeusb-ng

(results from custom passthru.tests runner below)

  43 passthru.tests entries built (10 unique):

- calamares.passthru.tests.calamares-nixos (calamares-3.4.2)
- calamares-nixos.passthru.tests.calamares-nixos (calamares-3.4.2)
- grub2.passthru.tests

- nixos-grub-basic (vm-test-run-grub)
- nixos-grub-efi (vm-test-run-grub-efi)
- nixos-grub-graphical (vm-test-run-grub-graphical)
- nixos-grub-hashed-password (vm-test-run-grub-hashed-password)
- nixos-grub-mirrored-boots (vm-test-run-grub-mirrored-boots)
- nixos-install-grub-uefi (vm-test-run-installer-simpleUefiGrub)
- nixos-install-grub-uefi-spec (vm-test-run-installer-simpleUefiGrubSpecialisation)
- nixos-install-simple (vm-test-run-installer-simple)

- grub2_efi.passthru.tests

- nixos-grub-basic (vm-test-run-grub)
- nixos-grub-efi (vm-test-run-grub-efi)
- nixos-grub-graphical (vm-test-run-grub-graphical)
- nixos-grub-hashed-password (vm-test-run-grub-hashed-password)
- nixos-grub-mirrored-boots (vm-test-run-grub-mirrored-boots)
- nixos-install-grub-uefi (vm-test-run-installer-simpleUefiGrub)
- nixos-install-grub-uefi-spec (vm-test-run-installer-simpleUefiGrubSpecialisation)
- nixos-install-simple (vm-test-run-installer-simple)

- grub2_ieee1275.passthru.tests

- nixos-grub-basic (vm-test-run-grub)
- nixos-grub-efi (vm-test-run-grub-efi)
- nixos-grub-graphical (vm-test-run-grub-graphical)
- nixos-grub-hashed-password (vm-test-run-grub-hashed-password)
- nixos-grub-mirrored-boots (vm-test-run-grub-mirrored-boots)
- nixos-install-grub-uefi (vm-test-run-installer-simpleUefiGrub)
- nixos-install-grub-uefi-spec (vm-test-run-installer-simpleUefiGrubSpecialisation)
- nixos-install-simple (vm-test-run-installer-simple)

- grub2_xen.passthru.tests

- nixos-grub-basic (vm-test-run-grub)
- nixos-grub-efi (vm-test-run-grub-efi)
- nixos-grub-graphical (vm-test-run-grub-graphical)
- nixos-grub-hashed-password (vm-test-run-grub-hashed-password)
- nixos-grub-mirrored-boots (vm-test-run-grub-mirrored-boots)
- nixos-install-grub-uefi (vm-test-run-installer-simpleUefiGrub)
- nixos-install-grub-uefi-spec (vm-test-run-installer-simpleUefiGrubSpecialisation)
- nixos-install-simple (vm-test-run-installer-simple)

- grub2_xen_pvh.passthru.tests

- nixos-grub-basic (vm-test-run-grub)
- nixos-grub-efi (vm-test-run-grub-efi)
- nixos-grub-graphical (vm-test-run-grub-graphical)
- nixos-grub-hashed-password (vm-test-run-grub-hashed-password)
- nixos-grub-mirrored-boots (vm-test-run-grub-mirrored-boots)
- nixos-install-grub-uefi (vm-test-run-installer-simpleUefiGrub)
- nixos-install-grub-uefi-spec (vm-test-run-installer-simpleUefiGrubSpecialisation)
- nixos-install-simple (vm-test-run-installer-simple)

- os-prober.passthru.tests.os-prober (vm-test-run-os-prober)

---
### `aarch64-linux`

  ✅ 11 packages built:

- calamares
- calamares-nixos
- grub2 (grub2_light)
- grub2_efi
- os-prober
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- timeshift
- woeusb-ng
