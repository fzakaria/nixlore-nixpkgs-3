From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Thu, 20 Nov 2014 19:46:40 +0000
Message-ID: <4678.c63867480@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-63867480
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Well, I thought it might have been useful since small, seemingly harmless changes to the syslinux configuration breaks unetbootin support. I've added a few notes in the code above the syslinux configuration of things I've found while messing with unetbootin, but there are likely others. Unetbootin needs to do quite a lot to be compatible with all the different distros, but it did result in large number of code paths.
Manual verification of unetbootin support is also fine though, it just shouldn't be forgotten when changing syslinux/iso-image related stuff.

@vcunat Thanks for reopening. Just as some background:
Basically, any system should be able to run the NixOS installer. There are 3 things that are important in a system: the architecture (x86_64 or x86), the bios (UEFI or legacy bios) and the install medium (USB or CD). NixOS already makes 1 ISO for each architecture, so we don't have to worry about that much. That leaves us with bios and install medium, 4 combinations. The ISO should be able to run on all of these combinations.

For legacy bios on USB you'll need a boot sector (the first 448 bytes). For legacy bios on CD you need an ISO filesystem, conveniently, the ISO header starts at an offset of 32768 bytes ([Wikipedia](http://en.wikipedia.org/wiki/ISO_9660#Overall_structure)). This is probably how syslinux makes the image file compatible for both USB and CD.
For UEFI on USB you need a partition table (byte 448-512) and a FAT32 partition and on the partition an `EFI` directory with `.efi` files. For UEFI on CD you need a ISO filesystem with again an `EFI` directory with `.efi` files.

In theory it should be possible to have a boot sector, a partition table, a FAT32 filesystem and an ISO filesystem all in one. Apparently, in practice people have found a way to do so. It sounds like a nightmare, but I've looked at how ArchLinux did it. The code in `iso-image.nix` and  should be very similar.

Lastly there is Unetbootin compatiblity. Unetbootin looks through an ISO for grub or syslinux configuration files and parses the file to find boot entries. Unetbootin then installs its own 'boot loader' (syslinux) on your USB stick, creates its own syslinux configuration based on the parsed boot entries and copies over the rest of the files from the ISO to the USB stick. Just a side-note to clear confusion: The boot loader of Unetbootin is in the (FAT32) _partition_, not in the first 448 bytes of the _disk_. This works because the Windows boot sector (which is in the first 448 bytes of the _disk_) is always installed when formatting your USB stick, it is also usually there when you buy a stick. The Windows boot loader looks for bootable/active FAT32 partitions and loads its boot loader. I had some trouble with this, because I cleared that boot sector (first 448 bytes of disk), which resulted in a black screen after writing the disk with Unetbootin. I needed to run `ms-sys -7 /dev/sdd` to install the Windows 7 boot sector onto my USB drive.

Anyway, it's sounds messy and it is, but I hope that clears up some confusion and magic.
