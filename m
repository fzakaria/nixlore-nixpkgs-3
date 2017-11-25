From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Aarch64 Netboot
Date: Sat, 25 Nov 2017 16:45:15 +0000
Message-ID: <32031.rc153049668@nixpkgs.nixlore.dev>
In-Reply-To: <32031.patch.08b8bc24cb81@nixpkgs.nixlore.dev>
References: <32031@nixpkgs.nixlore.dev> <32031.patch.08b8bc24cb81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32031#discussion_r153049668
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -84,7 +82,12 @@ with lib;
>          ];
>      };
>  
> -    system.build.netbootIpxeScript = pkgs.writeTextDir "netboot.ipxe" "#!ipxe\nkernel bzImage init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}\ninitrd initrd\nboot";
> +    system.build.netbootIpxeScript = pkgs.writeTextDir "netboot.ipxe" ''
> +      #!ipxe
> +      kernel ${system.boot.loader.kernelFile} init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}

The only thing changing here is `bzImage` is becoming variable.
