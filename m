From: "ddz" <ddz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd-network: add udhcpc.extraArgs option
Date: Sun, 04 Mar 2018 21:25:23 +0000
Message-ID: <36305.rc172065132@nixpkgs.nixlore.dev>
In-Reply-To: <36305.rc172061780@nixpkgs.nixlore.dev>
References: <36305@nixpkgs.nixlore.dev> <36305.rc172061780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36305#discussion_r172065132
X-GitHub-Login: ddz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
> @@ -47,6 +49,16 @@ in
>        '';
>      };
>  
> +    boot.initrd.network.udhcpc.extraArgs = mkOption {
> +      default = "";

Good catch, thank you. Addressed in 4f0596a.
