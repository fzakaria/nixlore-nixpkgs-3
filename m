From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow cloud-init to support creating btrfs partitions
Date: Wed, 14 Nov 2018 12:23:28 +0000
Message-ID: <50186.rc233425081@nixpkgs.nixlore.dev>
In-Reply-To: <50186.rc233414111@nixpkgs.nixlore.dev>
References: <50186@nixpkgs.nixlore.dev> <50186.rc233414111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50186#discussion_r233425081
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cloud-init.nix b/nixos/modules/services/system/cloud-init.nix
> @@ -29,6 +36,22 @@ in
>          '';
>        };
>  
> +      btrfs.enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Allow the cloud-init service to operate `btrfs` filesystem.

Maybe `provision` or `create`?
