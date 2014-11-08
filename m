From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Sat, 08 Nov 2014 00:52:00 +0000
Message-ID: <4678.c62237071@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-62237071
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've wrestled a bit with Unetbootin, but I haven't yet found a way to make the ISO compatible with Unetbootin yet. A few notes:

When using Unetbootin you already need to have formatted and partitioned your USB stick with Windows. If you're on Linux (like me) you need to partition and format the stick. I've done this with with Gparted: msdos partition table with one partition that has FAT32 filesystem. Next the partition needs to be flagged as bootable.

For people who do not have a Windows boot sector on the USB disk (like me), you'll have to add that using `ms-sys -7 /dev/sdX`. This was a major aha-moment for me, because I didn't understand how unetbootin and syslinux were putting a bootloader just on /dev/sdX1 and not /dev/sdX. The Windows disk-bootsector calls the bootsector of the FAT32 partition.

After installing the ISO with Unetbootin onto the partition, it'll boot into syslinux, but syslinux fails to find the right .c32 files. These are in `/isolinux` for us, but somehow unetbootin wants them in `/`. If I place them in `/`, I get a unetbootin/syslinux menu. I haven't yet figured out why it wants them in `/`, instead of the usual `/syslinux`. This might be related to the way unetbootin recognizes the ISO and the install-decisions it makes based on that, not sure yet. It also creates an `ubnkern` and `ubninit`: a custom kernel and init system that in turn will load the real kernel and init system based on our `syslinux.cfg`. I'm not sure yet why this is done, since calling the kernel directly from syslinux is fine for us. I'm not sure how to work around this yet.

Next I'll probably dig around the code of unetbootin to know how it is detecting the ISO and why it is doing these complex operations.
