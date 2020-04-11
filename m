From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zoneminder: fix evaluation with new php refactor
Date: Sat, 11 Apr 2020 19:25:36 +0000
Message-ID: <84952.rc407101337@nixpkgs.nixlore.dev>
In-Reply-To: <84952.rc407021155@nixpkgs.nixlore.dev>
References: <84952@nixpkgs.nixlore.dev> <84952.rc407021155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84952#discussion_r407101337
X-GitHub-Login: talyz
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

Both should be fine - go for what you think is most readable :) If you go for `services.phpfpm.pools.<name>.phpOptions`, you should probably use `php.withExtensions` instead of `php.buildEnv`, though.
