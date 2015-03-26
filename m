From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Thu, 26 Mar 2015 21:55:42 +0000
Message-ID: <4678.c86731909@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-86731909
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Since you mention `isolinux.bin` I presume this was on legacy bios hardware? At the moment I only have UEFI hardware available, but I can't reproduce this with qemu. I used commit e19ac24 like you have in v/iso-full.

I also see differences in the first bytes of isolinux.bin on the ISO compared to the original file. I don't know the details, but it could be intentional. It could have something to do with `eltorito-boot` option, though I'm not sure at this time. I also do not know whether this is indeed related to the problem you're seeing?

EDIT: I removed all `result` directories before generating the image. The directory is clean. The image that was generated was named:

```
/nix/store/6b50r6vfqnjiwcbjwc30lpx1i5wszi9s-iso9660-image/iso/nixos-minimal-15.05pre56789.gfedcba-x86_64-linux.iso
```

I tried it with qemu using:

```
cp /nix/store/6b50r6vfqnjiwcbjwc30lpx1i5wszi9s-iso9660-image/iso/nixos-minimal-15.05pre56789.gfedcba-x86_64-linux.iso /tmp/
sudo qemu-system-x86_64 -device piix3-usb-uhci -drive id=my_usb_disk,file=/tmp/nixos-minimal-15.05pre56789.gfedcba-x86_64-linux.iso,if=none -device usb-storage,drive=my_usb_disk
```

(qemu wants a writable ISO file if it emulates USB, that's why I first copied it)
