From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos 17.09.3023 installation via qemu fails to boot installer (Ubuntu 16.04.03 LTS)
Date: Thu, 23 Jan 2020 01:58:36 +0000
Message-ID: <36134.c577470367@nixpkgs.nixlore.dev>
In-Reply-To: <36134@nixpkgs.nixlore.dev>
References: <36134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36134#issuecomment-577470367
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this problem occurring as well.

The system boots up with QEMU easily when I use `-vga std`. But I try to use `-nographic` with the serial console  redirected I end up with:

```
kbd_mode: KDSKBMODE: Inappropriate ioctl for device
starting device mapper and LVM...
[    1.799591] random: lvm: uninitialized urandom read (4 bytes read)
mounting tmpfs on /...
mounting ../nix-store.squashfs on /nix/.ro-store...
[    1.862079] squashfs: version 4.0 (2009/01/31) Phillip Lougher
mounting tmpfs on /nix/.rw-store...
mounting unionfs on /nix/store...
stage 2 init script (/mnt-root//init) not found
```

Pretty strange error.
