From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS UEFI installation instructions incomplete
Date: Sun, 20 Sep 2015 02:48:46 +0000
Message-ID: <9096.c141731529@nixpkgs.nixlore.dev>
In-Reply-To: <9096@nixpkgs.nixlore.dev>
References: <9096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9096#issuecomment-141731529
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with gummiboot is that it supports reading far fewer
filesystems. I personally would recommend doing a dual bios / efi install
with grub and gpt. So you use gdisk to create a 2M bios boot
partition(ef02), 200MB or more /boot which is an efi system partition(ef00)
formatted as vfat, then the rest of the disk in any configuration. This
should give you maximal machine compatibility with barely any space
overhead. You can then use the same configs for both efi and bios.

On Sat, Sep 19, 2015, 19:06 Tony notifications@github.com wrote:

> I would change :
> 
> Instead of fdisk, you should use gdisk to partition your disks. You will
> need to have a separate partition for /boot with partition code EF00, and
> it should be formatted as a vfat filesystem.
> 
> To something similar to :
> 
> Instead of fdisk, you should use gdisk to partition your disks. You will
> need to have a separate partition for /boot with partition code EF00, it
> should be formatted as a vfat (fat32) filesystem, be of a minimum size of
> 100MB and the entire partition table layout of the disk must be in gpt
> format and not msdos. The gparted partitioning application which can be
> found on the NixOS desktop livecd has the ability to create gpt
> partitioning layouts.
> 
> And :
> 
> After having mounted your installation partition to /mnt, you must mount
> the boot partition to /mnt/boot.
> 
> To :
> 
> After having mounted your installation partition to /mnt, you must first
> mount the boot partition using the mount point /mnt/boot before running the
> nixos-install program.
> 
> In :
> https://nixos.org/nixos/manual/sec-installation.html#sec-uefi-installation
> but I do not have or want wiki access. Maybe someone who has; will see
> this and update. EFI is pretty much the normal way to install operating
> systems on any X86_64 computer now and has been for some time. So it is
> pretty important the information is concise and accurate.
> 
> Anyone have any opinions about whether it is better to recommend that the
> EFI firmware partition should be mounted as /boot/EFI and not mounted as
> the entire boot directory? Is it a gummiboot thing?
> I only mount /boot/EFI on my other Fedora flavoured system but it uses
> grub2-efi. Not very familiar with gummiboot.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9096#issuecomment-141727598.
