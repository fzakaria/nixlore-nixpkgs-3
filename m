From: "ninegua" <ninegua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Wed, 08 Feb 2017 04:16:07 +0000
Message-ID: <22241.c278224816@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-278224816
X-GitHub-Login: ninegua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood It is actually crashing while loading display-manager. Here is part of the log:
```
Feb 07 19:38:42 agent001 display-manager[1370]: (++) using VT number 7
Feb 07 19:38:42 agent001 display-manager[1370]: (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
Feb 07 19:38:42 agent001 dhcpcd[1378]: enp6s0: waiting for carrier
Feb 07 19:38:42 agent001 display-manager[1370]: (II) xfree86: Adding drm device (/dev/dri/card1)
Feb 07 19:38:42 agent001 display-manager[1370]: (II) xfree86: Adding drm device (/dev/dri/card0)
Feb 07 19:38:42 agent001 display-manager[1370]: (--) PCI: (0:3:0:0) 1002:67df:1462:3414 rev 207, Mem @ 0xb0000000/268435456, 0xc0000000/2097152, 0xc6400000/262144, I/O @ 0x00008000/256, BIOS @ 0x????????/131072
Feb 07 19:38:42 agent001 display-manager[1370]: (--) PCI:*(0:10:0:0) 1a03:2000:1043:85f9 rev 48, Mem @ 0xc4000000/33554432, 0xc6000000/131072, I/O @ 0x00004000/128, BIOS @ 0x????????/131072
Feb 07 19:38:42 agent001 display-manager[1370]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
Feb 07 19:38:42 agent001 display-manager[1370]: (II) "glx" will be loaded by default.
Feb 07 19:38:42 agent001 display-manager[1370]: (II) LoadModule: "glx"
Feb 07 19:38:42 agent001 display-manager[1370]: (II) Loading /nix/store/dwijal6cqxp3d1nhfkvy3rrl5wqpkrb7-amdgpu-pro-16.60-4.9.8/lib/xorg/modules/extensions/libglx.so
Feb 07 19:38:42 agent001 display-manager[1370]: (II) Module glx: vendor="X.Org Foundation"
Feb 07 19:38:42 agent001 display-manager[1370]:         compiled for 1.18.0, module version = 1.0.0
Feb 07 19:38:42 agent001 display-manager[1370]:         ABI class: X.Org Server Extension, version 9.0
Feb 07 19:38:42 agent001 display-manager[1370]: (==) AIGLX enabled
Feb 07 19:38:42 agent001 display-manager[1370]: (II) LoadModule: "modesetting"
Feb 07 19:38:42 agent001 display-manager[1370]: (II) Loading /nix/store/dwijal6cqxp3d1nhfkvy3rrl5wqpkrb7-amdgpu-pro-16.60-4.9.8/lib/xorg/modules/drivers/modesetting_drv.so
Feb 07 19:38:42 agent001 display-manager[1370]: (II) Module modesetting: vendor="X.Org Foundation"
Feb 07 19:38:42 agent001 display-manager[1370]:         compiled for 1.18.4, module version = 1.18.4
Feb 07 19:38:42 agent001 display-manager[1370]:         Module class: X.Org Video Driver
Feb 07 19:38:42 agent001 display-manager[1370]:         ABI class: X.Org Video Driver, version 20.0
Feb 07 19:38:42 agent001 display-manager[1370]: (II) LoadModule: "amdgpu"
Feb 07 19:38:42 agent001 display-manager[1370]: (II) Loading /nix/store/dwijal6cqxp3d1nhfkvy3rrl5wqpkrb7-amdgpu-pro-16.60-4.9.8/lib/xorg/modules/drivers/amdgpu_drv.so
Feb 07 19:38:42 agent001 display-manager[1370]: (II) Module amdgpu: vendor="X.Org Foundation"
Feb 07 19:38:42 agent001 display-manager[1370]:         compiled for 1.18.4, module version = 1.2.99
Feb 07 19:38:42 agent001 display-manager[1370]:         Module class: X.Org Video Driver
Feb 07 19:38:42 agent001 display-manager[1370]:         ABI class: X.Org Video Driver, version 20.0
Feb 07 19:38:42 agent001 display-manager[1370]: (II) modesetting: Driver for Modesetting Kernel Drivers: kms
Feb 07 19:38:42 agent001 display-manager[1370]: (II) AMDGPU: Driver for AMD Radeon:
Feb 07 19:38:42 agent001 display-manager[1370]:         All GPUs supported by the amdgpu kernel driver
Feb 07 19:38:42 agent001 dhcpcd[1378]: enp7s0: waiting for carrier
Feb 07 19:38:42 agent001 kernel: IPv6: ADDRCONF(NETDEV_UP): enp6s0: link is not ready
Feb 07 19:38:42 agent001 kernel: IPv6: ADDRCONF(NETDEV_UP): enp7s0: link is not ready
Feb 07 19:38:42 agent001 display-manager[1370]: (II) modeset(0): using drv /dev/dri/card0
Feb 07 19:38:42 agent001 display-manager[1370]: (II) [KMS] Kernel modesetting enabled.
Feb 07 19:38:42 agent001 display-manager[1370]: (II) AMDGPU(G0): ShareFD: disabled
Feb 07 19:38:42 agent001 display-manager[1370]: (DB) AMDGPU(G0): open fd=11
Feb 07 19:38:42 agent001 display-manager[1370]: (II) modeset(0): display fd=14 render fd=14
Feb 07 19:38:42 agent001 kernel: vgaarb: device changed decodes: PCI:0000:03:00.0,olddecodes=io+mem,decodes=none:owns=none
Feb 07 19:38:42 agent001 display-manager[1370]: (II) modeset(0): Creating default Display subsection in Screen section
Feb 07 19:38:42 agent001 display-manager[1370]:         "Screen-modesetting[0]" for depth/fbbpp 24/32
Feb 07 19:38:42 agent001 display-manager[1370]: (==) modeset(0): Depth 24, (==) framebuffer bpp 32
Feb 07 19:38:42 agent001 display-manager[1370]: (==) modeset(0): RGB weight 888
Feb 07 19:38:42 agent001 display-manager[1370]: (==) modeset(0): Default visual is TrueColor
Feb 07 19:38:42 agent001 display-manager[1370]: (II) Loading sub module "glamoregl"
Feb 07 19:38:42 agent001 display-manager[1370]: (II) LoadModule: "glamoregl"
Feb 07 19:38:42 agent001 display-manager[1370]: (II) Loading /nix/store/dwijal6cqxp3d1nhfkvy3rrl5wqpkrb7-amdgpu-pro-16.60-4.9.8/lib/xorg/modules/libglamoregl.so
Feb 07 19:38:42 agent001 display-manager[1370]: (II) Module glamoregl: vendor="X.Org Foundation"
Feb 07 19:38:42 agent001 display-manager[1370]:         compiled for 1.18.4, module version = 1.0.0
Feb 07 19:38:42 agent001 kernel: BUG: unable to handle kernel NULL pointer dereference at 00000000000000a8
Feb 07 19:38:42 agent001 kernel: IP: [<ffffffffc09a3d60>] amdttm_pool_populate+0x110/0x5e0 [amdttm]
```
