From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Sun, 15 Sep 2019 17:52:09 +0000
Message-ID: <68265.c531585621@nixpkgs.nixlore.dev>
In-Reply-To: <68265@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#issuecomment-531585621
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the only thing I did to get X11 booting was set `services.xserver.videoDrivers = [ "modesetting" ];`.

:/ that's what I did, and X11 doesn't start, doesn't see any screen.

> Issues with the rpi foundation drivers are that a lot of their work is 32-bit only

Yes, that's a known irritating thing from the ecosystem.

> -- fortunately it does seem like the hardware has some level of upstream support. I got some level of openGLES by doing the following:

Here, does "upstream" mean the raspberry pi foundation, or the mainline kernel?

* * *

Tested by adding the config fragment from the last comment:

```
[   209.631] (II) The server relies on udev to provide the list of input devices.
        If no devices become available, reconfigure udev or disable AutoAddDevices.
[   209.631] (II) Loader magic: 0x5f5d10
[   209.631] (II) Module ABI versions:
[   209.631]    X.Org ANSI C Emulation: 0.4
[   209.631]    X.Org Video Driver: 24.0
[   209.631]    X.Org XInput driver : 24.1
[   209.631]    X.Org Server Extension : 10.0
[   209.632] (++) using VT number 7

[   209.633] (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
[   209.633] (II) no primary bus or device found
[   209.634] (II) "glx" will be loaded by default.
[   209.634] (II) LoadModule: "glx"
[   209.634] (II) Loading /nix/store/7swc8v8vg1mg8agdci4ga94g3ljqjhrb-xorg-server-1.20.5/lib/xorg/modules/extensions/libglx.so
[   209.637] (II) Module glx: vendor="X.Org Foundation"
[   209.637]    compiled for 1.20.5, module version = 1.0.0
[   209.637]    ABI class: X.Org Server Extension, version 10.0
[   209.637] (II) LoadModule: "modesetting"
[   209.637] (II) Loading /nix/store/7swc8v8vg1mg8agdci4ga94g3ljqjhrb-xorg-server-1.20.5/lib/xorg/modules/drivers/modesetting_drv.so
[   209.638] (II) Module modesetting: vendor="X.Org Foundation"
[   209.638]    compiled for 1.20.5, module version = 1.20.5
[   209.638]    Module class: X.Org Video Driver
[   209.638]    ABI class: X.Org Video Driver, version 24.0
[   209.638] (II) modesetting: Driver for Modesetting Kernel Drivers: kms
[   209.638] (WW) Falling back to old probe method for modesetting
[   209.638] (EE) open /dev/dri/card0: No such file or directory
[   209.638] (WW) Falling back to old probe method for modesetting
[   209.638] (EE) open /dev/dri/card0: No such file or directory
[   209.638] (EE) No devices detected.
[   209.638] (EE)
Fatal server error:
[   209.638] (EE) no screens found(EE)
[   209.638] (EE)
Please consult the The X.Org Foundation support
         at http://wiki.x.org
 for help.
[   209.638] (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
[   209.639] (EE)
[   209.644] (EE) Server terminated with error (1). Closing log file.
```
