From: "marler8997" <marler8997@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox display fails when `VMSVGA` Graphics Controller
Date: Sat, 23 Mar 2019 06:07:10 +0000
Message-ID: <58070.c475842959@nixpkgs.nixlore.dev>
In-Reply-To: <58070@nixpkgs.nixlore.dev>
References: <58070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58070#issuecomment-475842959
X-GitHub-Login: marler8997
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I booted with the `VMSGA` graphics controller and the `VBoxSVGA` controller and captured the kernel log by adding `console=ttyS0` to the kernel command line.  I'm attaching both log files here.

Even though the `VMSVGA` continued to boot...the graphics were completely hosed in the "NixOS State 1" part of boot, whch is near the beginning of the log file.

The most noteworthy lines that could be indicating what is happening are these 2 lines in the `VMSVGA` logfile that don't appear in the `VBoxSVGA` logfile:
```
[    0.423014] [drm:vmw_host_log [vmwgfx]] *ERROR* Failed to send log
[    0.423497] [drm:vmw_host_log [vmwgfx]] *ERROR* Failed to send log
```

As it's related to DRM seems like it's likely reporting an error related to why graphics completely stop working.
[nixos-serial-VMSVGA.txt](https://github.com/NixOS/nixpkgs/files/2999060/nixos-serial-VMSVGA.txt)
[nixos-serial-VBoxSvga.txt](https://github.com/NixOS/nixpkgs/files/2999061/nixos-serial-VBoxSvga.txt)
