From: "ilyaigpetrov" <ilyaigpetrov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Sat, 11 Feb 2017 19:20:32 +0000
Message-ID: <5829.c279169119@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-279169119
X-GitHub-Login: ilyaigpetrov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have the same problem: absolutely black screen after gummiboot, but boots OK if UEFI is off.

Tried NixOS 16.09 and 17.03, graphical and minimal via USB flash dongle labeled NIXOS_ISO created with `dd` or rufus.

Tried different options:  
`loglevel=7 nomodeset systemd.unit=rescue.target debug acpi=0 acpi_osi=linux acpi_backlight=vendor noalpic i915.i915_enable_rc6=1 i915.modeset=0 radeon.modeset=0 nouveau.modeset=0 pci=nocrs modprobe.blacklist=nouveau`.

[Similar problem in Ubuntu (turning off NIC in BIOS helped)](http://askubuntu.com/questions/385159/ubuntu-13-10-installer-live-fails-to-boot-from-dvd-usb-on-uefi). Didn't help me.

Will it be possible to boot in lagacy BIOS mode, install NixOS and then switch back to UEFI?
