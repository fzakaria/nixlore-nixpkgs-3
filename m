From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EBS root volume resizing doesn't work on m5.* instances
Date: Thu, 04 Jan 2018 11:15:15 +0000
Message-ID: <33417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33417
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After deploying a NixOS machine with
```
      deployment.ec2.instanceType = "m5.large";
      deployment.ec2.ebsInitialRootDiskSize = 30;
```
the root filesystem is only 2 GB:
```
/dev/disk/by-label/nixos  2.0G  765M  1.1G  42% /
```
though the disk has the correct size:
```
# cat /proc/partitions 
...
 259        0   31457280 nvme0n1
 259        1    2096128 nvme0n1p1
```

NixOS 17.09.2356.cb751f9b1c3, AMI ID ami-d40185ad.

The probable fix is that we need to point `grow-partition.nix` at the right device. From the boot log:
```
Jan 04 11:06:48 localhost stage-1-init: skipping unknown device type /dev/xvd[abcde]*
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33417
