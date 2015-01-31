From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Sat, 31 Jan 2015 13:12:53 +0000
Message-ID: <4678.c72317281@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-72317281
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QEMU tests:
- `qemu-kvm -cdrom minimal.iso` OK
- `qemu-system-x86_64 -enable-kvm -bios ovmf.bin -cdrom minimal.iso`, OK, failing for @kylescottmcgill 
- `qemu-kvm -device piix3-usb-uhci -drive id=my_usb_disk,file=minimal.iso,if=none -device usb-storage,drive=my_usb_disk` OK
- `qemu-kvm -bios ovmf.bin -device piix3-usb-uhci -drive id=my_usb_disk,file=minimal.iso,if=none -device usb-storage,drive=my_usb_disk` OK

Real eeepc x86-64 hardware:
- `cp minimal.iso /dev/sdc && sync`, FAIL, I get the same problem of @kylescottmcgill. It cannot find the filesystem:

```
mount: mounting /mnt-root/iso/nix-store.squashfs on /mnt-root/nix/.ro-store failed: No such file or directory
```

And also some other errors before that hinting that the filesystem could not be found.

**Note**: after trying multiple times, it eventually booted. It must be some general timing problem, probably not related to the bootloader.
- With unetbootin installed on /dev/sdc1, OK!

**Memtest**: doesn't work neither with qemu nor with real hardware. Whatever key I press, it reboots.
Additionally, the unetbootin memtest entry will boot nixos instead of memtest.
