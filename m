From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: Allow booting nixos from a subdirectory of the root device
Date: Sat, 12 Jul 2014 16:18:01 +0000
Message-ID: <3143.c48816590@nixpkgs.nixlore.dev>
In-Reply-To: <3143@nixpkgs.nixlore.dev>
References: <3143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3143#issuecomment-48816590
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok there's a little problem, when running nixos tests:

```
client1# Writing superblocks and filesystem accounting information: done
client1# 
client1# mounting xchg on /tmp/xchg...
client1# mounting shared on /tmp/shared...
client1# mounting store on /nix/store...
client1# checking /dev/vda...
client1# fsck (busybox 1.22.1, 2014-05-30 02:05:39 UTC)
client1# [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda
client1# /dev/vda: clean, 11/32768 files, 6257/131072 blocks
client1# mounting /dev/vda on /...
client1# chmod: /mnt-root/tmp: No such file or directory
client1# stage 2 init script (/mnt-root//nix/store/pbn5dyc2qbhcl05vgx3kw8i0v629v68j-nixos-14.10.git.a120a5b/init) not found
client1# [    2.812839] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
```

Will try to solve this problem.
