From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Thu, 12 Sep 2019 16:46:00 +0000
Message-ID: <9735.c530909834@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-530909834
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth cold you post a log of your `nixos-rebuild switch`? I applied your patches but seems that `nixos-rebuild switch` still does not work for me:

```
[root@nixos:~]# nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/ls4sspqmwsbpg466y5v8qg47vfcq64kp-system-units.drv
  /nix/store/2y806mgkbd4lc5q5zy28bk4n6ps7yqpp-etc.drv
  /nix/store/0wmh6v4fbkh6549scnlq1fr748fpidr1-nixos-system-nixos-19.03.173481.8a30e242181.drv
building '/nix/store/ls4sspqmwsbpg466y5v8qg47vfcq64kp-system-units.drv'...
building '/nix/store/2y806mgkbd4lc5q5zy28bk4n6ps7yqpp-etc.drv'...
building '/nix/store/0wmh6v4fbkh6549scnlq1fr748fpidr1-nixos-system-nixos-19.03.173481.8a30e242181.drv'...
stopping the following units: sys-kernel-debug.mount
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
warning: error(s) occurred while switching to the new configuration
```
