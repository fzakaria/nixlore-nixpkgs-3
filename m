From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Thu, 20 Sep 2018 16:55:29 +0000
Message-ID: <45412.rc219241150@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r219241150
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -36,6 +104,20 @@ in
> [...]
> +        description = "attribute set of { uuid = name }";
> +        example = { "xxxxx-xxx-xxxxx-xxxx" = "username1"; "yyyyyy-yyy-yyyyy-yyyy" = "username2"; };
> +      };
> +
> +      serverProperties = mkOption {
> +        type = types.attrs; # can have bool, strings, and ints.
> +        default = {};
> +        description = "server.properties to use for minecraft server these attributes take priority and are merged with defaultServerProperties";

Would be nice to keep the lines below 80 columns using the `''` quotes
