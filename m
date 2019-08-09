From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: Add oneOf, extension of either to a list of types
Date: Fri, 09 Aug 2019 09:40:11 +0000
Message-ID: <65728.rc312403980@nixpkgs.nixlore.dev>
In-Reply-To: <65728.rc312359971@nixpkgs.nixlore.dev>
References: <65728@nixpkgs.nixlore.dev> <65728.rc312359971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65728#discussion_r312403980
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -36,7 +36,7 @@ in {
>      };
>  
>      config = mkOption {
> -      type = attrsOf (nullOr (either (either bool int) str));
> +      type = attrsOf (nullOr (oneOf [ bool int str ]));

I don't think `null` is a type? And I prefer the `nullOr (oneOf ...)`, because it gives the meaning of "either unset or one of these"
