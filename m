From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Sun, 06 Jan 2019 12:23:30 +0000
Message-ID: <9735.c451737555@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-451737555
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just another note:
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
mount: /run/keys: cannot mount ramfs read-only.
mount: /run/wrappers: cannot remount tmpfs read-write, is write-protected.
Activation script snippet 'specialfs' failed (32)
setting up tmpfiles
the following new units were started: getty@tty1.service
warning: the following units failed: sys-kernel-config.mount

● sys-kernel-config.mount - Kernel Configuration File System
   Loaded: loaded (/nix/store/kinpd6wss80pf2d04jnvvmw25lzkrlbq-systemd-239/example/systemd/system/sys-kernel-config.mount; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sun 2019-01-06 12:19:58 UTC; 56ms ago
    Where: /sys/kernel/config
     What: configfs
     Docs: https://www.kernel.org/doc/Documentation/filesystems/configfs/configfs.txt
           https://www.freedesktop.org/wiki/Software/systemd/APIFileSystems

Jan 06 12:19:58 nixos systemd[1]: Mounting Kernel Configuration File System...
Jan 06 12:19:58 nixos mount[853]: mount: /sys/kernel/config: permission denied.
Jan 06 12:19:58 nixos systemd[1]: sys-kernel-config.mount: Mount process exited, code=exited status=32
Jan 06 12:19:58 nixos systemd[1]: sys-kernel-config.mount: Failed with result 'exit-code'.
Jan 06 12:19:58 nixos systemd[1]: Failed to mount Kernel Configuration File System.
warning: error(s) occurred while switching to the new configuration
```

I compared that with `images:ubuntu/18.04`:
```
root@ubuntu1:~# systemctl status sys-kernel-config.mount
● sys-kernel-config.mount - Kernel Configuration File System
   Loaded: loaded (/lib/systemd/system/sys-kernel-config.mount; static; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sun 2019-01-06 11:59:57 UTC; 20min ago
    Where: /sys/kernel/config
     What: configfs
     Docs: https://www.kernel.org/doc/Documentation/filesystems/configfs/configfs.txt
           https://www.freedesktop.org/wiki/Software/systemd/APIFileSystems
  Process: 52 ExecMount=/bin/mount configfs /sys/kernel/config -t configfs (code=exited, status=32)

Jan 06 11:59:57 ubuntu1 mount[52]: mount: /sys/kernel/config: permission denied.
Jan 06 11:59:57 ubuntu1 systemd[1]: sys-kernel-config.mount: Mount process exited, code=exited status=32
Jan 06 11:59:57 ubuntu1 systemd[1]: sys-kernel-config.mount: Failed with result 'exit-code'.
Jan 06 11:59:57 ubuntu1 systemd[1]: Failed to mount Kernel Configuration File System.
Warning: Journal has been rotated since unit was started. Log output is incomplete or unavailable.
```
So I guess that's not critical?!
