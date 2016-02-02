From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EC2 EBS instances use ephemeral disks for /nix unionfs
Date: Tue, 02 Feb 2016 17:41:18 +0000
Message-ID: <12613.c178707977@nixpkgs.nixlore.dev>
In-Reply-To: <12613@nixpkgs.nixlore.dev>
References: <12613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12613#issuecomment-178707977
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh boy. I deployed an instance and then stopped/started, and yes, it's completely broken.
`mounting /dev/disk/by-label/nixos on /...
mounting /dev/xvdb on /disk0...
checking /dev/xvdb...
fsck (busybox 1.23.2, )
[fsck.ext3 (1) -- /mnt-root/disk0] fsck.ext3 -a /dev/xvdb
/dev/xvdb: recovering journal
/dev/xvdb: clean, 11/1966080 files, 167442/7862400 blocks
mounting /dev/xvdb on /disk0...
switch_root: can't execute '/nix/store/r0z1hccslxxv6d58brrhs7yz67mkkh0z-nixos-15.09.706.45128de/init': No such file or directory
[    0.526609] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100`
