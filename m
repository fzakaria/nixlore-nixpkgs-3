From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zoneminder: fix evaluation with new php refactor
Date: Sat, 11 Apr 2020 05:34:44 +0000
Message-ID: <84952.rc407021155@nixpkgs.nixlore.dev>
In-Reply-To: <84952.patch.e958afa0a9a1@nixpkgs.nixlore.dev>
References: <84952@nixpkgs.nixlore.dev> <84952.patch.e958afa0a9a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84952#discussion_r407021155
X-GitHub-Login: etu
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

Since you're already using `buildEnv` instead of `withExtensions` you're off to a good start when it comes to the phpOptions as you have defined below.

Look here: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/php.section.md#installing-php-with-packages

And you can see how you can customize the options as well.

Other than that I would think that it should work, unless you're based on a too old master because we had a bug in the original PR that has been fixed in a later version of master. That fix comes from this PR: https://github.com/NixOS/nixpkgs/pull/84721
