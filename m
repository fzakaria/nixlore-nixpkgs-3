From: "NULLx76" <NULLx76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Mon, 22 Feb 2021 16:54:45 +0000
Message-ID: <9735.c783516325@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-783516325
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to get a NixOS LXC container running on Proxmox.

After manually fixing `/proc` like so (as mentioned by @rowhit)
```
mkdir /mnt/proc
mount -t proc proc /mnt/proc
```
(I also have to do this every boot).

It seems to sortof work, however I still get the following errors:
```
[root@nixos:~]# nixos-rebuild switch 
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
mount: /dev: cannot remount devtmpfs read-write, is write-protected.
mount: /dev/pts: cannot remount devpts read-write, is write-protected.
mount: /dev/shm: cannot remount tmpfs read-write, is write-protected.
mount: /proc: cannot remount proc read-write, is write-protected.
mount: /run: cannot remount tmpfs read-write, is write-protected.
mount: /run/keys: cannot remount ramfs read-write, is write-protected.
mount: /run/wrappers: cannot remount tmpfs read-write, is write-protected.
Activation script snippet 'specialfs' failed (32)
reloading user units for root...
setting up tmpfiles
fchownat() of /run/keys failed: Read-only file system
fchownat() of /run/keys failed: Read-only file system
warning: the following units failed: sys-kernel-debug.mount

● sys-kernel-debug.mount - Kernel Debug File System
     Loaded: loaded (/nix/store/22v4nwml3aflc0cy68b089sbjlx9xiyv-systemd-246.6/example/systemd/system/sys-kernel-debug.mount; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Mon 2021-02-22 16:30:40 UTC; 159ms ago
      Where: /sys/kernel/debug
       What: debugfs
       Docs: https://www.kernel.org/doc/Documentation/filesystems/debugfs.txt
             https://www.freedesktop.org/wiki/Software/systemd/APIFileSystems
        CPU: 5ms

Feb 22 16:30:40 nixos systemd[1]: Mounting Kernel Debug File System...
Feb 22 16:30:40 nixos mount[890]: mount: /sys/kernel/debug: permission denied.
Feb 22 16:30:40 nixos systemd[1]: sys-kernel-debug.mount: Mount process exited, code=exited, status=32/n/a
Feb 22 16:30:40 nixos systemd[1]: sys-kernel-debug.mount: Failed with result 'exit-code'.
Feb 22 16:30:40 nixos systemd[1]: Failed to mount Kernel Debug File System.
warning: error(s) occurred while switching to the new configuration
```
Is this normal?

The [NixOS Wiki](https://nixos.wiki/wiki/Proxmox_Linux_Container) does mention the mount errors but not the service nor the `/proc` fixes needed.
