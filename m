From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/docker-containers.nix: enhance functionality
Date: Mon, 27 Jan 2020 09:09:46 +0000
Message-ID: <78366.rc371125295@nixpkgs.nixlore.dev>
In-Reply-To: <78366.patch.0fa422068a46@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev> <78366.patch.0fa422068a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366#discussion_r371125295
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -10,11 +10,21 @@ let
> [...]
>          };
>  
> +        imageFile = mkOption {
> +          type = with types; nullOr package;
> +          default = null;
> +          description = ''
> +            Path to an image file to load instead of pulling from a registry.
> +            If defined, do not pull from registry.

Maybe it would be nice to say the `image` option still needs to be provided since it is used as the image name.
