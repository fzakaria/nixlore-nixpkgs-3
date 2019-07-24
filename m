From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: support 0750 for data directory
Date: Wed, 24 Jul 2019 05:31:03 +0000
Message-ID: <65245.rc306632713@nixpkgs.nixlore.dev>
In-Reply-To: <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
References: <65245@nixpkgs.nixlore.dev> <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65245#discussion_r306632713
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -80,6 +82,23 @@ in
>          '';
>        };
>  
> +      groupAccess = mkOption {
> +        type = types.bool;
> +        default = false;
> +        example = true;

Nitpick: unnecessary example for boolean option.
