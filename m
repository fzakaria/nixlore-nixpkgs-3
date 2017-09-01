From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OSError: [Errno 30] Read-only file system: '/boot/efi/nixos/vgbwi0dnqv79j3k051myc6vbyqkjwns6-linux-4.9.37-bzImage.efi'
Date: Fri, 01 Sep 2017 11:43:04 +0000
Message-ID: <28817.c326559709@nixpkgs.nixlore.dev>
In-Reply-To: <28817@nixpkgs.nixlore.dev>
References: <28817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28817#issuecomment-326559709
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, @grahamc helped me diagnose and resolve the issue. The following is what we did:

**1. Check `/boot` is mounted**

We checked that `/boot` was mounted using `mount`; in the output, the line: 

    "/dev/nvme0n1p1 on /boot type vfat (ro,relatime,fmask=0022,dmask=0022,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro)"

**2. Looked for errors relating to '/boot'**

Used `dmesg | grep nvme0n1p1` to look for errors related to `/boot` in the kernel message buffer; this yielded:

    [    2.732212] FAT-fs (nvme0n1p1): Volume was not properly unmounted. Some data may be corrupt. Please run fsck.
    [ 1535.306323] FAT-fs (nvme0n1p1): error, fat_free_clusters: deleting FAT entry beyond EOF
    [ 1535.306325] FAT-fs (nvme0n1p1): Filesystem has been set read-

**3. Unmounted '/boot' and ran `fsck` on it**

Unmounted `/boot` and checked for filesystem errors using the following:

    sudo umount /boot
    sudo fsck nvme0n1p1

The check found a dirty bit and a mismatch between some sector counts, and I followed the recommended steps to correct it.

**4. Remounted '/boot' and rebooted the system**

Remounting:

    sudo mount /dev/nvme0n1p1 /boot

and voila! Problem solved. Rebooted and now all my generations work again.
