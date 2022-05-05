From: "karantan" <karantan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Thu, 05 May 2022 09:40:55 +0000
Message-ID: <22211.c1118362326@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-1118362326
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is still relevant. I successfully increased disk size on NixOS 21.05 with the following commands:

```
$ nix-shell -p cloud-utils
...

[nix-shell:~]# lsblk
NAME    MAJ:MIN RM SIZE RO TYPE MOUNTPOINT
xvda    202:0    0  50G  0 disk 
├─xvda1 202:1    0   1M  0 part 
└─xvda2 202:2    0  35G  0 part /

[nix-shell:~]# growpart /dev/xvda 2
CHANGED: partition=2 start=4096 old: size=73396191 end=73400287 new: size=104853471 end=104857567

[nix-shell:~]# resize2fs /dev/xvda2
resize2fs 1.46.2 (28-Feb-2021)
Filesystem at /dev/xvda2 is mounted on /; on-line resizing required
old_desc_blocks = 5, new_desc_blocks = 7
The filesystem on /dev/xvda2 is now 13106683 (4k) blocks long.
```
