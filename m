From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.nvidiaOptimus.disable no longer works
Date: Thu, 17 Aug 2017 08:13:50 +0000
Message-ID: <28333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28333
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current versions of `nixos-unstable` (like 129f8d7e99) can no longer load the `bbswitch` module on my Latitude E7450 laptop:

~~~
$ modprobe -v bbswitch                                                  root/git/master 
insmod /run/current-system/kernel-modules/lib/modules/4.9.43/misc/bbswitch.ko 
modprobe: ERROR: could not insert 'bbswitch': No such device
~~~

The systemd journal says:

~~~~
kernel: bbswitch: version 0.8
kernel: bbswitch: Found integrated VGA device 0000:00:02.0: \_SB_.PCI0.GFX0
kernel: bbswitch: Found discrete VGA device 0000:03:00.0: \_SB_.PCI0.RP05.D034
kernel: bbswitch: failed to evaluate \_SB_.PCI0.RP05.D034._DSM {0xF8,0xD8,0x86,0xA4,0xDA,0x0B,0x1B,0x47,0xA7,0x2B,0x60,0x42,0xA6,0xB5,0xBE,0xE0} 0x100 0x0 {0x00,0x00,0x00,0x00}: AE_NOT_FO
kernel: bbswitch: failed to evaluate \_SB_.PCI0.RP05.D034._DSM {0xA0,0xA0,0x95,0x9D,0x60,0x00,0x48,0x4D,0xB3,0x4D,0x7E,0x5F,0xEA,0x12,0x9F,0xD4} 0x102 0x0 {0x00,0x00,0x00,0x00}: AE_NOT_FO
kernel: bbswitch: failed to evaluate \_SB_.PCI0.GFX0._DSM {0xA0,0xA0,0x95,0x9D,0x60,0x00,0x48,0x4D,0xB3,0x4D,0x7E,0x5F,0xEA,0x12,0x9F,0xD4} 0x102 0x0 {0x00,0x00,0x00,0x00}: AE_NOT_FOUND
kernel: bbswitch: No suitable _DSM call found.
~~~~

This used to work fine in previous versions of NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28333
