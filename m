From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Fri, 03 Aug 2018 18:06:18 +0000
Message-ID: <23590.rc207624137@nixpkgs.nixlore.dev>
In-Reply-To: <23590.patch.23e033901618@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev> <23590.patch.23e033901618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#discussion_r207624137
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -86,6 +116,18 @@ in
> [...]
> +    warnings =
> +      if !cfg.nixosState.isSupported
> +      then
> +        let
> +          description =
> +            if cfg.nixosState.description == null
> +            then ""
> +            else "\n${cfg.nixosState.description}";

`description = lib.optionalString (cfg.nixosState.description != null) "\n${cfg.nixosState.description}";`
