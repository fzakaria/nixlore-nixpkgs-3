From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Mon, 23 Feb 2015 23:47:22 +0000
Message-ID: <4678.c75663881@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-75663881
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Aah that explains it. I'll make sure to remove those symlinks before running nix-build next time. I hope that it shouldn't really affect the build output itself?

In the meantime I had another go at my current version (https://github.com/bobvanderlinden/nixpkgs/commit/42299093553a344c3ccdd7420dfcf405468c2d17 aka https://github.com/bobvanderlinden/nixpkgs/tree/feature-syslinuxiso).

I generated the iso_minimal and ran Qemu with UEFI directly after that (`sudo qemu-system-x86_64 -device piix3-usb-uhci -drive id=my_usb_disk,file=/nix/store/6pn8gb1hq4xydbw398iw31ikpmkrh36j-iso9660-image/iso/nixos-minimal-15.05pre56789.gfedcba-x86_64-linux.iso,if=none -device usb-storage,drive=my_usb_disk -bios /usr/share/ovmf/x64/ovmf_x64.bin`). To my suprise, this worked fine.

I burned the ISO to a thumbdrive and ran Qemu in the same manner on the thumbdrive disk (/dev/sdd): also worked fine.

Since this wasn't working on feature-syslinuxiso-20150203 (as in my previous comment), I was again surprised. So, I tried the USB thumbdrive in my laptop and... yup it worked there too... I think I'm going a bit mad... or it is getting too late... but whatever the case I'm quite confused.

So, summary of what I've done (including the last 2 comments):
- First attempt using bobvanderlinden/feature-syslinuxiso:
  - All Qemu boot unit-tests work: UEFI, legacy, USB, CD. (including bootUefiUsb)
  - Legacy booting worked on my PC (Gigabyte) and laptop (Lenovo).
  - UEFI was not recognized on my PC (Gigabyte) and also laptop (Lenovo).
- Attempt using bobvanderlinden/feature-syslinuxiso-20150203:
  - bootUefiUsb unit-test succeeds.
  - Burning iso_minimal onto a USB thumbdrive and running Qemu with UEFI on it does not boot.
- Second attempt using bobvanderlinden/feature-syslinuxiso:
  - Running Qemu with UEFI with iso_minimal does boot.
  - Burning iso_minimal onto an USB thumbdrive and running Qemu with UEFI on it does boot.
  - Running iso_minimal on an USB thumbdrive on my laptop does boot.
