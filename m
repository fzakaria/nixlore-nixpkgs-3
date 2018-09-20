From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Thu, 20 Sep 2018 17:51:27 +0000
Message-ID: <45412.rc219259108@nixpkgs.nixlore.dev>
In-Reply-To: <45412.rc219239047@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.rc219239047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r219259108
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -36,6 +104,20 @@ in
> [...]
>        };
>  
> +      # use https://mcuuid.net/ to get minecraft uuid for username
> +      whitelist = mkOption {
> +        type = types.nullOr (types.attrsOf types.str);
> +        default = null;
> +        description = "attribute set of { uuid = name }";
> +        example = { "xxxxx-xxx-xxxxx-xxxx" = "username1"; "yyyyyy-yyy-yyyyy-yyyy" = "username2"; };

Good point. Looking at the whitelist.json format https://brian.carnell.com/articles/2014/adding-users-to-whitelist-json-in-minecraft-server-1-8/ . I agree that this is much more understandable.
