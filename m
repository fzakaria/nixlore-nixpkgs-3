From: "aniketd" <aniketd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service fails to start #2
Date: Sat, 04 Apr 2020 23:33:35 +0000
Message-ID: <74736.c609104283@nixpkgs.nixlore.dev>
In-Reply-To: <74736@nixpkgs.nixlore.dev>
References: <74736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74736#issuecomment-609104283
X-GitHub-Login: aniketd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sharing some information I learned while trying to get my setup working, here. I don’t have a working system yet, I’m still trying to get it to work.

1. 1. On version `19.09`, `amdgpu-pro` errors out with `abiCompat`, specifically that it is compatible with xserver `1.19` and not `1.20`. (`1.20` is the default on `19.09` at the moment)

2. Using `amdgpu`, the OS gets installed alright, but X11 server exits with an error upon trying to `startx`. Logs below (`~/.xorg.log`):
```
[...]
[   856.488] (==) Using config file: "/etc/X11/xorg.conf"
[   856.489] (==) Using config directory: "/etc/X11/xorg.conf.d"
[   856.489] (==) Using system config directory "/nix/store/z927pbwkkwagg0lx4imiyfip1jkxpy5j-xorg-server-1.20.5/share/X11/xorg.conf.d"
[   856.489] (==) ServerLayout "Layout[all]"
[   856.489] (**) |-->Screen "Screen-amdgpu[0]" (0)
[   856.489] (**) |   |-->Monitor "<default monitor>"
[   856.489] (**) |   |-->Device "Device-amdgpu[0]"
[   856.489] (==) No monitor specified for screen "Screen-amdgpu[0]".
        Using a default monitor configuration.
[   856.489] (**) |-->Screen "Screen-radeon[0]" (1)
[   856.489] (**) |   |-->Monitor "<default monitor>"
[   856.489] (**) |   |-->Device "Device-radeon[0]"
[   856.489] (==) No monitor specified for screen "Screen-radeon[0]".
        Using a default monitor configuration.
[   856.489] (**) Option "DontZap" "on"
[   856.489] (**) Option "AllowMouseOpenFail" "on"
[   856.489] (==) Automatically adding devices
[   856.489] (==) Automatically enabling devices
[   856.489] (==) Automatically adding GPU devices
[   856.489] (==) Max clients allowed: 256, resource mask: 0x1fffff
[   856.489] (**) FontPath set to:
[...]
[   856.494] (II) AMDGPU(0): [KMS] drm report modesetting isn't supported.
[   856.494] (WW) VGA arbiter: cannot open kernel arbiter, no multi-card support
[   856.494] (EE) Screen 0 deleted because of no matching config section.
[   856.494] (II) UnloadModule: "amdgpu"
[   856.494] (EE) Device(s) detected, but none match those in the config file.
[   856.494] (EE)
Fatal server error:
[   856.494] (EE) no screens found(EE)
[   856.494] (EE)
Please consult the The X.Org Foundation support
         at http://wiki.x.org
 for help.
[   856.494] (EE) Please also check the log file at "/home/aniketd/.xorg.log" for additional information.
[   856.494] (EE)
[   856.495] (EE) Server terminated with error (1). Closing log file.
```
3. I tried to be smart with a `/etc/X11/xorg.conf.d/20-radeon.conf`, with the following contents:
```
Section "Device"
        Identifier "RADEON HDMI"
        Driver "amdgpu"
        Screen 0
EndSection

Section "Screen"
        Identifier "Screen 0"
        Device "RADEON HDMI"
EndSection
```
But my hunch is that this didn’t get picked up, because it led to no difference in the `.xorg.log` output.

**note**: You see “amdgpu” and “radeon” both in the generation of the xorg configuration most likely because I used videoDrivers = [ "amdgpu" "radeon" ]; (although I’m not super sure about this)

I don’t know what I should do next.

[ the same posted [on discourse](https://discourse.nixos.org/t/working-amdgpu-configurations/2305/11?u=aniketd) ]
