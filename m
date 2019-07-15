From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] IPXE EFI netboot fix
Date: Mon, 15 Jul 2019 18:22:16 +0000
Message-ID: <64815.rc303571734@nixpkgs.nixlore.dev>
In-Reply-To: <64815.patch.e4837acf21f8@nixpkgs.nixlore.dev>
References: <64815@nixpkgs.nixlore.dev> <64815.patch.e4837acf21f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64815#discussion_r303571734
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -84,7 +84,7 @@ with lib;
>  
>      system.build.netbootIpxeScript = pkgs.writeTextDir "netboot.ipxe" ''
>        #!ipxe
> -      kernel ${pkgs.stdenv.hostPlatform.platform.kernelTarget} init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}
> +      kernel ${pkgs.stdenv.hostPlatform.platform.kernelTarget} init=${config.system.build.toplevel}/init initrd=initrd ${toString config.boot.kernelParams}

:+1:
