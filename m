From: "svavs" <svavs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WebkitGTK/NVIDIA] Epiphany sometimes doesn't display websites
Date: Sat, 29 May 2021 21:58:06 +0000
Message-ID: <32580.c850904780@nixpkgs.nixlore.dev>
In-Reply-To: <32580@nixpkgs.nixlore.dev>
References: <32580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-850904780
X-GitHub-Login: svavs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same situation on my system running Cinnamon. 
Unable to see the Google webpage when adding online accounts (white background). 
It works running `env WEBKIT_DISABLE_COMPOSITING_MODE=1 cinnamon-settings online-accounts`.

```
❯ hwinfo --gfx 
16: PCI 100.0: 0302 3D controller                               
  Model: "nVidia GM107M [GeForce GTX 960M]"
  Vendor: pci 0x10de "nVidia Corporation"
  Device: pci 0x139b "GM107M [GeForce GTX 960M]"
  Driver: "nvidia"
  Driver Modules: "nvidia"

25: PCI 02.0: 0300 VGA compatible controller (VGA)
  Model: "Intel HD Graphics 530"
  Vendor: pci 0x8086 "Intel Corporation"
  Device: pci 0x191b "HD Graphics 530"
  Driver: "i915"
  Driver Modules: "i915"
```

```
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.119, NixOS, 20.09.4169.ac60476ed94 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-20.09.4169.ac60476ed94"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
