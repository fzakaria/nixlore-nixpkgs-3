From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Thu, 20 Sep 2018 17:10:37 +0000
Message-ID: <45412.rc219245864@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r219245864
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -4,6 +4,68 @@ with lib;
> [...]
> +    spawn-animals = true;
> +    spawn-monsters = true;
> +    spawn-npcs = true;
> +    spawn-protection = 16;
> +    use-native-transport = true;
> +    view-distance = 10;
> +    white-list = false;
> +  };

If you have the type of the `serverProperties` option specified correctly, you can just put these values into the `config` section like `minecraft-server.serverProperties = { ... };`. This will then merge it automatically into the user specified values. To have the user override them however you need a `mkDefault` for each one of the options though (use a `mapAttrs` for that), I think a single `serverProperties = mkDefault { ... }` would remove all defaults if the user set any value.
