From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Mon, 23 Feb 2015 23:41:50 +0000
Message-ID: <4678.c75662858@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-75662858
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric the different hash is because your whole nixpkgs directory is
copied as channel in the iso. So it changes everytime if you have a
"result" symlink in there.

On Tue, Feb 24, 2015 at 12:09 AM, bobvanderlinden notifications@github.com
wrote:

> Ok, another update.
> 
> I had another go at my previous version. Build it and tested it on my
> laptop. The laptop wouldn't recognize the USB disk as a UEFI disk. I tried
> a different USB thumbdrive just to be sure, same problem.
> 
> Now I ran Qemu on the same image (sudo qemu-system-x86_64 -device
> piix3-usb-uhci -drive id=my_usb_disk,file=$DEVICE,if=none -device
> usb-storage,drive=my_usb_disk -bios /usr/share/ovmf/x64/ovmf_x64.bin),
> which also did not recognize the device as a UEFI bootable disk.
> 
> So, I tried to run the bootUefiUsb unit-test (nix-build
> nixos/tests/boot.nix -A bootUefiUsb.x86_64) which booted fine! Looking at
> the output it does seem like it did indeed booted with UEFI (I see a
> gummiboot menu) and it also seems to have booted from USB (I see it
> recognized /dev/sda); The unit-test seems to be working correctly.
> 
> There must be something different between iso_minimal (what I generate for
> USB thumbdrives) and the ISO that is generated from the unit-tests in
> regards to UEFI. I'll have a look at this tomorrow.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-75658176.

## 

NixOS Linux http://nixos.org
