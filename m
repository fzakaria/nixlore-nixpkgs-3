From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Sun, 15 Jan 2017 03:42:52 +0000
Message-ID: <21403.c272671438@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403#issuecomment-272671438
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker wrote:
> If we know what filesystem should be on particular partition, can't we actually check if it is(blkid -o value -s TYPE /dev/block/device), and format if no filesystem is found?

This is exactly the problem here: We *do* know that a particular file system should be on a particular partition, but we don't know whether the device is the one we really want.

Right now we have different matcher implementations to search for the right set of devices. These matchers however rely on the *initial* state.

So let's say the initial situation is like this with `/dev/sda` and `/dev/sdb` being internal disks and `/dev/sdc` being an USB drive:

partitions | /dev/sda | /dev/sdb | /dev/sdc
-------------|-------------|-------------|-------------
partition 1 | NTFS | unpartitioned | ext4
partition 2 | unpartitioned | unpartitioned | XFS

So we want to only partition `/dev/sda` and `/dev/sdb` with the following storage configuration:

```nix
{
  storage.disk.sda = {};
  storage.disk.sdb = {};
  storage.partition.root.size = "fill";
  storage.partition.root.targetDevice = "disk.sda";
  storage.partition.data.size = "fill";
  storage.partition.data.targetDevice = "disk.sdb";
  btrfs.data.devices = [ "partition.data" ];

  fileSystems."/" = { storage = "partition.root"; fsType = "xfs"; };
  fileSystems."/data" = { storage = "btrfs.data"; fsType = "btrfs"; };
}
```

The resulting partition layout will be:

partitions | /dev/sda | /dev/sdb | /dev/sdc
-------------|-------------|-------------|-------------
partition 1 | NTFS | btrfs (data) | ext4
partition 2 | XFS (root) | | XFS

So let's say after reboot the whole layout looks like this:

partitions | /dev/sda | /dev/sdb | /dev/sdc | /dev/sdd
-------------|-------------|-------------|-------------|-------------
partition 1 | unpartitioned | btrfs | NTFS | btrfs (data)
partition 2 | | | XFS | XFS (root) |

In this case `/dev/sdc` is the same as `/dev/sda` from before and `/dev/sdd` is `/dev/sdb` from before and we now have two more disks which are now enumerated before the disks we had earlier.

With the above storage config run again we now have:

partitions | /dev/sda | /dev/sdb | /dev/sdc | /dev/sdd
-------------|-------------|-------------|-------------|-------------
partition 1 | XFS (root) | btrfs (data) | NTFS | btrfs (data)
partition 2 | | | XFS | XFS (root) |

This is clearly something we do *not* want to end up with and it gets even more dangerous if we "autoformat" in case something is missing.

@offlinehacker wrote:
> While this requires for partitions to be formated, labes or uuids could be used in rare cases where no filesystem is on partition.

If there is no file system, you don't have a UUID or label on a DOS disklabel.

@offlinehacker wrote:
> One other idea is to put devspec to some system path(/boot), so everytime devspec would be changed and applied old devspec partition information would be taken into account.

That makes more sense, especially because we can shovel more than just a UUID into such a partition. We had a discussion about this in IRC a few days ago where one similar idea was to put the information into the pre-boot gap usually used by GRUB.

However, this assumes the common case where there actually *is* a boot partition or a pre-boot gap. Unfortunately this won't work If you want to write a file system on a device without partitioning at all.
