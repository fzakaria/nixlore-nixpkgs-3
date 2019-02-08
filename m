From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Manual is wrong. How to install?
Date: Fri, 08 Feb 2019 04:42:22 +0000
Message-ID: <55332.c461688900@nixpkgs.nixlore.dev>
In-Reply-To: <55332@nixpkgs.nixlore.dev>
References: <55332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55332#issuecomment-461688900
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is BIOS mode on a UEFI machine, anyway, and how does it get invoked?

EFI computers support booting BIOS operating systems by providing BIOS services to the OS. They choose which services to provide, BIOS or EFI, based on the following considerations:
- if the last two bytes of the MBR, which is the first 512 bytes of the disk, are 0x55 0xAA, then it is considered BIOS-bootable
- if the partition table of the disk contains a partition of type EFI System, then it is considered EFI-bootable

The NixOS installer meets both criteria to support both types of boot.

> The installer's boot menu only shows these options

I meant the boot disk selection menu. On the third screenshot [here](https://www.asus.com/support/FAQ/1030858/), the motherboard offers EFI boot of the ST2000DX01 disk as the first option, and BIOS boot of the same disk as the third option.

> The manual mentions CSM (Compatibility Support Module), but this option was removed in the updated UEFI.

[Here](http://forum.asrock.com/forum_posts.asp?TID=3096&title=no-csm-option-extreme7) a user reports that they did not have the CSM option until they updated the firmware.

So, you can try any of these options:
- use the EFI entry in the boot disk selection menu if it presents two entries for the installer; your motherboard manual does not mention how to enter this menu, but you could try enabling Boot Manager, or disabling Full Screen Logo, since it may obscure the key to enter the menu
- boot the installer in BIOS mode, wipe the BIOS support indicator from the disk with the installer with `dd bs=1 count=2 seek=510 conv=notrunc if=/dev/zero of=/dev/?` (where `?` is `sd?` or `nvme?n?`; look at the output of `mount` or `blkid `), then boot the installer again
- update firmware, disable CSM, then install (after installation you can probably enable CSM back, it won't matter)
- just install in the BIOS mode by following the manual for BIOS systems (then it will not boot if you later disable CSM)
