From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: fix dconf database
Date: Wed, 24 Jun 2020 11:25:47 +0000
Message-ID: <85992.rc444825861@nixpkgs.nixlore.dev>
In-Reply-To: <85992.rc444797916@nixpkgs.nixlore.dev>
References: <85992@nixpkgs.nixlore.dev> <85992.rc444797916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85992#discussion_r444825861
X-GitHub-Login: jtojnar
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

I was also confused by this but profiles are not packages, they are just file paths.
