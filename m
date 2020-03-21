From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Sat, 21 Mar 2020 04:11:26 +0000
Message-ID: <25311.c601991446@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-601991446
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. the display manager issue no longer applies as kde4 has been dropped
2. the `atd` bit is straight forward
3. the zfs part is purely documentation

So in my book this is *completely* safe to merge. Unless somebody puts up some resistance I'm going to go ahead and do that in a few days time.

The other part of this is that there are still a number of services that pull this in, so the safest way if you don't want/need it is to disable `systemd-udev-settle` completely. Of course that doesn't mean we shouldn't clean things up.

``` $ rg -c systemd-udev-sett
nixos/tests/misc.nix:2
nixos/modules/config/console.nix:1
nixos/modules/hardware/ksm.nix:1
nixos/modules/security/lock-kernel-modules.nix:1
nixos/modules/virtualisation/anbox.nix:1
nixos/modules/virtualisation/libvirtd.nix:1
nixos/modules/virtualisation/openvswitch.nix:1
nixos/modules/virtualisation/lxd.nix:1
nixos/modules/services/hardware/acpid.nix:1
nixos/modules/services/hardware/brltty.nix:2
nixos/modules/services/hardware/tcsd.nix:1
nixos/modules/services/hardware/trezord.nix:1
nixos/modules/services/scheduling/atd.nix:2
nixos/modules/services/networking/dhcpcd.nix:2
nixos/modules/services/x11/xserver.nix:2
nixos/modules/system/boot/networkd.nix:2
nixos/modules/system/boot/systemd.nix:2
nixos/modules/tasks/filesystems/zfs.nix:2
```
