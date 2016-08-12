From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Fri, 12 Aug 2016 10:09:01 +0000
Message-ID: <12895.c239410094@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-239410094
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using bc025e8 and with `pr-12895-vm.nix` containing:
``` nix
{ config, pkgs, ... }:

{
  services.xserver.enable = true;

  users.extraUsers.testUser = {
    isNormalUser = true;
    uid = 1000;
    password = "";
    extraGroups = ["wheel"];
  };
}
```
`$ nix-build -I nixos-config=./pr-12895-vm.nix '<nixpkgs/nixos>' -A vm && ./result/bin/run-nixos-vm`

X server fails to start. I think guilty error is in `/var/log/X.0.log`:
```
[     4.782] (==) Matched modesetting as autoconfigured driver 0
[     4.782] (II) LoadModule: "modesetting"
[     4.783] (II) Loading /nix/store/d0ll8j95yvvs4kk1dzkq5sx1f19c7lv0-xorg-server-1.18.3/lib/xorg/modules/drivers/modesetting_drv.so
[     4.783] (EE) Failed to load /nix/store/d0ll8j95yvvs4kk1dzkq5sx1f19c7lv0-xorg-server-1.18.3/lib/xorg/modules/drivers/modesetting_drv.so: /nix/store/d0ll8j95yvvs4kk1dzkq5sx1f19c7lv0-xorg-server-1.18.3/lib/xorg/modules/drivers/modesetting_drv.so: undefined symbol: shadowRemove
[     4.783] (II) UnloadModule: "modesetting"
[     4.783] (II) Unloading modesetting
[     4.783] (EE) Failed to load module "modesetting" (loader failed, 7)
```
