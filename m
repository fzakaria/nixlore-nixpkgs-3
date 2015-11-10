From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS UEFI installation instructions incomplete
Date: Tue, 10 Nov 2015 10:00:55 +0000
Message-ID: <9096.c155374877@nixpkgs.nixlore.dev>
In-Reply-To: <9096@nixpkgs.nixlore.dev>
References: <9096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9096#issuecomment-155374877
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this http://askubuntu.com/questions/660023/how-to-install-ubuntu-14-04-64-bit-with-a-dual-boot-raid-1-partition-on-an-uefi/660038?noredirect=1#comment1018427_660038 it shows an easy way to setup EFI System Partition on multiple drives.

This means I'm going to ignore BIOS booting and will not have a `biosboot` partition. I will try putting ESP on `/boot/efi`. While `/boot` will just be on the main data partition which will be handled by ZFS.

So with 2 drives, this means I will only need to occasionally sync the `/boot/efi` only when I'm changing the bootloader itself. If I update the kernels which will be `/boot/kernels` that will not require any syncing of the ESP across the disks.

How would `boot.loader.grub.efiSupport` deal with such a configuration? Or what about gummiboot?
