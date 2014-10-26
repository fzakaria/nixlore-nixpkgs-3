From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Sun, 26 Oct 2014 21:58:15 +0000
Message-ID: <4678.c60534124@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-60534124
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this, I've used the following:

```
$ nix-build nixos/release.nix -A iso_minimal.x86_64-linux

# CD-rom with legacy bios
$ qemu-system-x86_64 -cdrom $(cat result/nix-support/hydra-build-products | cut -f3 -d' ')

# CD-rom with UEFI bios
$ qemu-system-x86_64 -bios /usr/share/ovmf/x86_64/ovmf.bin -cdrom $(cat result/nix-support/hydra-build-products | cut -f3 -d' ')

# USB with legacy bios
$ sudo qemu-system-x86_64 -device piix3-usb-uhci -drive id=my_usb_disk,file=$(cat result/nix-support/hydra-build-products | cut -f3 -d' '),if=none -device usb-storage,drive=my_usb_disk

# USB with UEFI bios
$ sudo qemu-system-x86_64 -bios /usr/share/ovmf/x86_64/ovmf.bin -device piix3-usb-uhci -drive id=my_usb_disk,file=$(cat result/nix-support/hydra-build-products | cut -f3 -d' '),if=none -device usb-storage,drive=my_usb_disk
```

As for real hardware:

I've tested this on an Asus 1215N. It has a legacy bios and it booted the ISO from USB as well as CD-rom. 
I've also tested this on a Macbook Air. It has a UEFI bios and it booted the ISO from USB as well as CD-rom. The USB/CD-rom were emulated by a Google Nexus 5 through DriveDroid.
