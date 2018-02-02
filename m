From: "mlieberman85" <mlieberman85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest AMI doesn't resize root partition to match volume size
Date: Fri, 02 Feb 2018 19:27:15 +0000
Message-ID: <34538.c362682069@nixpkgs.nixlore.dev>
In-Reply-To: <34538@nixpkgs.nixlore.dev>
References: <34538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34538#issuecomment-362682069
X-GitHub-Login: mlieberman85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the output of journalctl during startup around resizing the filesystem:

```
Feb 02 19:21:12 localhost kernel: random: lvm: uninitialized urandom read (4 bytes read)
Feb 02 19:21:12 localhost stage-1-init: FAILED: partition-number must be a number
Feb 02 19:21:12 localhost stage-1-init: checking /dev/disk/by-label/nixos...
Feb 02 19:21:12 localhost stage-1-init: fsck (busybox 1.27.2)
Feb 02 19:21:12 localhost stage-1-init: [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos
Feb 02 19:21:12 localhost stage-1-init: nixos: clean, 55628/131072 files, 209994/524032 blocks
Feb 02 19:21:12 localhost stage-1-init: resizing /dev/disk/by-label/nixos...
Feb 02 19:21:12 localhost kernel: input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
Feb 02 19:21:12 localhost kernel: random: fast init done
Feb 02 19:21:12 localhost stage-1-init: nixos: 55628/131072 files (0.1% non-contiguous), 209994/524032 blocks
Feb 02 19:21:12 localhost stage-1-init: resize2fs 1.43.4 (31-Jan-2017)
Feb 02 19:21:12 localhost stage-1-init: The filesystem is already 524032 (4k) blocks long.  Nothing to do!
Feb 02 19:21:12 localhost stage-1-init: mounting /dev/disk/by-label/nixos on /...
Feb 02 19:21:12 localhost kernel: EXT4-fs (nvme0n1p1): mounted filesystem with ordered data mode. Opts: (null)
Feb 02 19:21:12 localhost stage-1-init: getting EC2 instance metadata...
Feb 02 19:21:12 localhost stage-1-init: wget: server returned error: HTTP/1.1 404 Not Found
Feb 02 19:21:12 localhost stage-1-init: skipping unknown device type /dev/xvd[abcde]*
Feb 02 19:21:12 localhost kernel: EXT4-fs (nvme0n1p1): re-mounted. Opts: (null)
Feb 02 19:21:12 localhost unknown: booting system configuration /nix/store/qgnvn1gz06c7m55l2nqjq04h8ady4wxs-nixos-system-unnamed-17.09.2681.59661f21be6
```
