From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stopping display-manager leads to black screen on 15.09
Date: Tue, 06 Oct 2015 03:42:14 +0000
Message-ID: <9755.c145734296@nixpkgs.nixlore.dev>
In-Reply-To: <9755@nixpkgs.nixlore.dev>
References: <9755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9755#issuecomment-145734296
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:).  I tried switching from 15.09 to a full system built off of master (83a5cfb), and unfortunately downgrading to 2.99.917 doesn't fly here, X just fails to start:

```
[    54.800] (WW) Falling back to old probe method for cirrus
[    54.800] (II) intel(0): Using Kernel Mode Setting driver: i915, version 1.6.0 20150327
[    54.800] (WW) Falling back to old probe method for vesa
[    54.800] (WW) Falling back to old probe method for modesetting
[    54.800] (--) intel(0): Integrated Graphics Chipset: Intel(R) HD Graphics 4600
[    54.800] (--) intel(0): CPU: x86-64, sse2, sse3, ssse3, sse4.1, sse4.2, avx, avx2
[    54.800] (II) intel(0): Creating default Display subsection in Screen section
    "Screen-intel[0]" for depth/fbbpp 24/32
[    54.800] (==) intel(0): Depth 24, (--) framebuffer bpp 32
[    54.800] (==) intel(0): RGB weight 888
[    54.800] (==) intel(0): Default visual is TrueColor
[    54.801] (EE) 
[    54.801] (EE) Backtrace:
[    54.801] (EE) 0: /nix/store/w4nh4907ihcbm0szg6q5n56g5ija5bqh-xorg-server-1.17.2/bin/X (xorg_backtrace+0x49) [0x587a19]
[    54.801] (EE) 1: /nix/store/w4nh4907ihcbm0szg6q5n56g5ija5bqh-xorg-server-1.17.2/bin/X (0x400000+0x18b999) [0x58b999]
[    54.801] (EE) 2: /nix/store/hd6km3hscbgl2yw8nx7lr5z9s8h89p04-glibc-2.21/lib/libpthread.so.0 (0x7f4fa188a000+0x103e0) [0x7f4fa189a3e0]
[    54.801] (EE) 
[    54.801] (EE) Segmentation fault at address 0x0
[    54.801] (EE) 
Fatal server error:
[    54.801] (EE) Caught signal 11 (Segmentation fault). Server aborting
[    54.801] (EE) 
[    54.801] (EE) 
Please consult the The X.Org Foundation support 
     at http://wiki.x.org
 for help. 
[    54.801] (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
[    54.801] (EE) 
[    54.804] (EE) Server terminated with error (1). Closing log file.
```
