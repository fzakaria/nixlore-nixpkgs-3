From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpstan: install bash completion
Date: Sat, 02 Jan 2027 13:04:30 +0000
Message-ID: <610107.rc5122491088@nixpkgs.nixlore.dev>
In-Reply-To: <610107.rc5122365007@nixpkgs.nixlore.dev>
References: <610107@nixpkgs.nixlore.dev> <610107.rc5122365007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610107#discussion_r5122491088
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
> @@ -33,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
>            finalAttrs.passthru.php
>          ]
>        }
> +  ''
> +  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    # PHPStan only supports bash and registers the completion for phpstan.phar

Opted to remove the entire comment. First I thought it useful, but it's kinda obvious if you read the code on the other hand.
