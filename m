From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Thu, 03 Jul 2014 02:39:39 +0000
Message-ID: <3125.c47860867@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47860867
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so the md0 is getting turned into md127 after a successful `nixos-install && reboot`. So everything installs, GRUB installs on the newly GPT formatted disks using `sgdisk` commands. I used a dual BIOS and EFI system partition suggested by the `sgdisk` documention (http://www.rodsbooks.com/gdisk/sgdisk-walkthrough.html). (But I don't think the EFI partition should be interfering with this)

Here's the setup with `sgdisk -p /dev/sdb`, this is the same with `dev/sda`:

```
Number  Start (sector)    End (sector)  Size       Code  Name
   1            2048          4095   1024.0 KiB    EF02  BIOS Boot partition
   2            4096          106495   50.0 MiB    EF00  EFI System Partition
   3          106496         208895   50.0 MiB     FD00  /boot RAID Partition
   4          208896      16777182   7.9 GiB   8300  Data Partition
```

I tried to use mdadm to create md0:

```
# no need for metadata since GRUB 2 supports metadata >1.0
yes | mdadm --create /dev/md0 --level=1 --raid-devices=2 /dev/sda3 /dev/sdb3
# other stuff here...
mkfs.ext4 -m 0 -L boot /dev/md0
mount /dev/md0 /mnt/boot
```

Once I reboot, md0 is gone, replaced by md127 and of course `/boot` is completely empty. Then this happens:

```
Welcome to emergence mode! After logging in, type "journalctl -xb" to view system logs, "systemctl reboot" to reboot, "systemctl default" to try again to boot into default mode.
Press enter for maintenance (or type Control-D to continue):
```

Here's the lsblk at this point:

![screenshot at 12-19-29](https://cloud.githubusercontent.com/assets/640797/3464880/8613da6e-0258-11e4-8748-a126db930561.png)

@wizeman also in the wiki it says `--build` but this is not compatiable with the `--metadata` option.

So I then tried to just go with BIOS Boot Partition, /boot Partition and Data Partition without the EFI System Partition. This time GRUB keeps complaining saying `Path 'boot/grub' is not readable by GRUB on boot. Installation is impossible. Aborting`. This is weird.
