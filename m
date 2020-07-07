From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: fix dconf database
Date: Tue, 07 Jul 2020 10:14:19 +0000
Message-ID: <85992.rc450757819@nixpkgs.nixlore.dev>
In-Reply-To: <85992.rc444797916@nixpkgs.nixlore.dev>
References: <85992@nixpkgs.nixlore.dev> <85992.rc444797916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85992#discussion_r450757819
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -4,13 +4,24 @@ with lib;
> [...]
> +    '' + (
> +      concatStringsSep "\n" (
> +        mapAttrsToList (
> +          name: path: ''
> +            ln -s ${path} $out/profile/${name}
> +          ''
> +        ) cfg.profiles
> +      )

I understand, thanks!
