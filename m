From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql module: add option to bind to an address
Date: Thu, 15 Jun 2017 14:06:56 +0000
Message-ID: <26598.rc122211327@nixpkgs.nixlore.dev>
In-Reply-To: <26598.patch.d847b5c76323@nixpkgs.nixlore.dev>
References: <26598@nixpkgs.nixlore.dev> <26598.patch.d847b5c76323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26598#discussion_r122211327
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -58,6 +59,13 @@ in
>          ";
>        };
>  
> +      bind = mkOption {
> +        type = types.nullOr types.string;

I think `types.str` makes more sense here.
