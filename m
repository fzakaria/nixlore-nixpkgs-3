From: "ngortheone" <ngortheone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix root volume resizing on EC2 KVM instances (M5, C5, etc)
Date: Thu, 19 Apr 2018 17:27:19 +0000
Message-ID: <39164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39164
X-GitHub-Login: ngortheone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
https://github.com/NixOS/nixpkgs/issues/33417
https://github.com/NixOS/nixpkgs/issues/33092

Root volume resizing was broken on new KVM instances because of the way partition name was computed
```
rootDevice="$(readlink -f "$rootDevice")"
        parentDevice="$(lsblk -npo PKNAME "$rootDevice")"
        TMPDIR=/run sh $(type -P growpart) "$parentDevice" "''${rootDevice#$parentDevice}"
```
`"''${rootDevice#$parentDevice}"` results in `p1` instead of `1` when root device is nvme disk

resulting in small root partition
```
# lsblk
NAME        MAJ:MIN RM SIZE RO TYPE MOUNTPOINT
nvme0n1     259:0    0  32G  0 disk
└─nvme0n1p1 259:2    0  2G  0 part /
```

Suggested solution borrowed from here:
https://git.launchpad.net/cloud-initramfs-tools/tree/growroot/scripts/local-bottom/growroot
(lines 38 - 49)


Performed testing on m4 and m5 instances and confirmed that fix works

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39164
base-commit: b3d50c7afa10858894d49a153fdb0b922f3b20e6
