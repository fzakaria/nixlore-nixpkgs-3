From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Aarch64 Netboot
Date: Sat, 25 Nov 2017 21:43:21 +0000
Message-ID: <32031.rc153055016@nixpkgs.nixlore.dev>
In-Reply-To: <32031.rc153049557@nixpkgs.nixlore.dev>
References: <32031@nixpkgs.nixlore.dev> <32031.rc153049557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32031#discussion_r153055016
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -18,17 +18,15 @@ with lib;
> [...]
> +  config = rec {
>      # Don't build the GRUB menu builder script, since we don't need it
>      # here and it causes a cyclic dependency.
>      boot.loader.grub.enable = false;
>  
>      # !!! Hack - attributes expected by other modules.
> -    system.boot.loader.kernelFile = "bzImage";
> -    environment.systemPackages = [ pkgs.grub2 pkgs.grub2_efi pkgs.syslinux ];

I don't, systemPackages doesn't impact pkgs here. Fixed up the kernelTarget issue, added grub2_efi on aarch64.
