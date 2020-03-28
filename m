From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The package amdgpu-pro is packaged for any kernel version even though kernel version is fixed
Date: Sat, 28 Mar 2020 16:30:15 +0000
Message-ID: <79562.c605484121@nixpkgs.nixlore.dev>
In-Reply-To: <79562@nixpkgs.nixlore.dev>
References: <79562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79562#issuecomment-605484121
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the driver supports Ubuntu 18.04.4 I think 5.3 should be the correct kernel. You can also try others, I always have trouble finding the correct dependencies on those driver sites :)

I would definitely try reusing as much as possible, maybe even use #46765 (the one you mentioned) as starting point.

As for testing, you can use a custom nixpkgs by building with `nixos-rebuild switch -I nixpkgs=/.../nixpkgs` (I am using switch/boot since you likely need to reboot to remove the previous driver). 
You also might want to use the unstable channel as described [here](https://nixos.wiki/wiki/Module#Developing_modules) to avoid rebuilds.

An impotant line to change is `nixpkgs.config.xorg.abiCompat = "1.19";` in `nixos/modules/hardware/video/amdgpu-pro.nix`. Nixos (unstable) uses 1.20 if I remember correctly. Maybe check this with your system/nixpkgs-source, I have only spend a few minutes looking into this module before.

If you need some help or another system to test just ping me :)
