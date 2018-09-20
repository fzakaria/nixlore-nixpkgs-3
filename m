From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Thu, 20 Sep 2018 16:49:03 +0000
Message-ID: <45412.rc219239047@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r219239047
X-GitHub-Login: infinisil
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

Why is this `uuid = name` instead of `name = uuid`? The latter seems to make more sense, and it's also how the whitelist file will look like. You could then even have the type of the uuid values be `types.strMatching "[0-9a-f]{8}-[0-9a-f]{4}..."`. You should also fix the example of the uuid's there, the pattern of uuid's seems to be xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
