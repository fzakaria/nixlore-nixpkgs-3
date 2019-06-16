From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvmgt: fix starting condition
Date: Sun, 16 Jun 2019 10:52:48 +0000
Message-ID: <62096.c502441489@nixpkgs.nixlore.dev>
In-Reply-To: <62096@nixpkgs.nixlore.dev>
References: <62096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62096#issuecomment-502441489
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92
> Have you tested this? (since I don't see any check-marks). 

It works
```
$ systemctl status kvmgt-i915-GVTg_V5_8
● kvmgt-i915-GVTg_V5_8.service - KVMGT VGPU i915-GVTg_V5_8
   Loaded: loaded (/nix/store/2ycqbzkrx7bmslykc258hnmyvi2r73a5-unit-kvmgt-i915-GVTg_V5_8.service/kvmgt-i915-GVTg_V5_8.service; linked; vendor preset: enabled)
   Active: active (exited) since Sun 2019-06-16 13:48:57 MSK; 1min 4s ago
  Process: 942 ExecStart=/nix/store/fyxcppddjg7abrand8n10gwzm5gknc48-bash-4.4-p23/bin/bash -c echo a297db4a-f4c2-11e6-90f6-d3b88d6c9525 > /sys/bus/pci/devices/0000:00:02.0/mdev_supported_types/i915-GVTg_V5_8/create (code=exited, status=0/>
 Main PID: 942 (code=exited, status=0/SUCCESS)

июн 16 13:48:57 nixos systemd[1]: Starting KVMGT VGPU i915-GVTg_V5_8...
июн 16 13:48:57 nixos systemd[1]: Started KVMGT VGPU i915-GVTg_V5_8.
```
> Can this be tested with any modern Intel GPU?

I think using 5th to 7th generation. I'm not sure they upstreamed support for 8th+ generations. Perhaps using latest kernel. Here's an instruction https://nixos.wiki/wiki/IGVT-g
