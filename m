From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Thu, 20 Sep 2018 17:52:03 +0000
Message-ID: <45412.rc219259307@nixpkgs.nixlore.dev>
In-Reply-To: <45412.rc219240959@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.rc219240959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r219259307
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -36,6 +104,20 @@ in
> [...]
> +        type = types.nullOr (types.attrsOf types.str);
> +        default = null;
> +        description = "attribute set of { uuid = name }";
> +        example = { "xxxxx-xxx-xxxxx-xxxx" = "username1"; "yyyyyy-yyy-yyyyy-yyyy" = "username2"; };
> +      };
> +
> +      serverProperties = mkOption {
> +        type = types.attrs; # can have bool, strings, and ints.

Does `types.either` accepts more than two types?
