From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpstan: install bash completion
Date: Sat, 02 Jan 2027 12:28:48 +0000
Message-ID: <610107.rc5122365007@nixpkgs.nixlore.dev>
In-Reply-To: <610107.patch.28b017552a08@nixpkgs.nixlore.dev>
References: <610107@nixpkgs.nixlore.dev> <610107.patch.28b017552a08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610107#discussion_r5122365007
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102122848.nsMwl6VFJrOKTPm3vCrHsGPBa27MCqiaOkbq5bEVtGg@z>

> diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
> @@ -33,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
>            finalAttrs.passthru.php
>          ]
>        }
> +  ''
> +  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    # PHPStan only supports bash and registers the completion for phpstan.phar

Nit: I would move the comment out of the content (bash), so that in case of update, there's no need to rebuild the whole thing.
