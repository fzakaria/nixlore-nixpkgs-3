From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zoneminder: fix evaluation with new php refactor
Date: Sat, 11 Apr 2020 19:36:37 +0000
Message-ID: <84952.rc407102342@nixpkgs.nixlore.dev>
In-Reply-To: <84952.rc407021155@nixpkgs.nixlore.dev>
References: <84952@nixpkgs.nixlore.dev> <84952.rc407021155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84952#discussion_r407102342
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
> @@ -63,9 +63,14 @@ let
> [...]
> +  phpPackage =
> +    let
> +      base = pkgs.php;
> +    in
> +      base.buildEnv {
> +        extensions = e: with e;
> +          base.enabledExtensions ++ [ apcu ];
> +      };

I personally think `withExtensions` + `phpOptions` is most readable. Just pushed this change. Thanks @etu and @talyz
