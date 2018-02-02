From: "mlieberman85" <mlieberman85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Latest AMI doesn't resize root partition to match volume size
Date: Fri, 02 Feb 2018 18:45:18 +0000
Message-ID: <34538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34538
X-GitHub-Login: mlieberman85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Latest 17.09 Ami -nixos-17.09.2681.59661f21be6-x86_64-hvm-ebs (ami-40bee63a) doesn't resize root partition to match volume size.

Unsure if related to https://github.com/NixOS/nixpkgs/issues/22211

### Steps to reproduce

Spin up an ec2 instance with EBS storage optimized, with a root volume of any size.

## Technical details
Output of fdisk and df:
```

Disk /dev/nvme0n1: 100 GiB, 107374182400 bytes, 209715200 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: dos
Disk identifier: 0x373af4ea

Device         Boot Start     End Sectors Size Id Type
/dev/nvme0n1p1       2048 4194303 4192256   2G 83 Linux

Filesystem               1M-blocks  Used Available Use% Mounted on
devtmpfs                       385     0       385   0% /dev
tmpfs                         3847     0      3847   0% /dev/shm
tmpfs                         1924     4      1921   1% /run
tmpfs                         3847     1      3847   1% /run/wrappers
/dev/disk/by-label/nixos      1983   765      1100  42% /
tmpfs                         3847     0      3847   0% /sys/fs/cgroup
tmpfs                          770     0       770   0% /run/user/0
```

Volume is 100G and I would expect the root partition to be also 100G.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34538
