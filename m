From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Thu, 03 Jul 2014 00:51:32 +0000
Message-ID: <3125.c47855258@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47855258
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the ordering issue has been fixed, but I could be wrong. Unfortunately I haven't raised an issue, and I also don't know if anyone else raised an issue or if there is one created already. I'm not even sure how to reproduce it anymore, TBH...

So feel free to use the zfs-mount service instead of systemd if it works for you, but I suspect you will run into fewer problems if you use systemd, as the rest of NixOS (and Linux in general) is better prepared to use systemd.

Regarding GPT, I have a GPT-formatted system but it doesn't have an EFI partition, it still uses grub. I'm afraid I can't help you with EFI as I don't have any system which uses that, nor do I have any experience with that...

FWIW, here's my partition table:

```
Number  Start (sector)    End (sector)  Size       Code  Name
   1            2048          104447   50.0 MiB    EF02  BIOS boot partition
   2          104448         4298751   2.0 GiB     FD00  Linux RAID
   3         4298752      1953525134   929.5 GiB   8300  Linux filesystem
```

Partition 1 contains installed grub code (I believe), partition 2 has an ext4 /boot partition with Linux software RAID (using mdadm), and partition 3 has a ZFS pool with a root and other filesystems.

In the "ZFS on NixOS" wiki page there's an example of how to create a RAIDed /boot partition using ext4 and Linux software RAID. I hope that helps...
