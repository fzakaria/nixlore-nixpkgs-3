From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Thu, 20 Sep 2018 17:12:27 +0000
Message-ID: <45412.rc219246449@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r219246449
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -4,6 +4,68 @@ with lib;
>  
>  let
>    cfg = config.services.minecraft-server;
> +  eulaFile = pkgs.writeText "eula.txt" ''
> +    # eula.txt manged by NixOS Configuration
> +    eula=${if cfg.eula then "true" else "false"}
> +  '';
> +  whitelistFile = pkgs.writeText "whitelist.json" (builtins.toJSON (lib.mapAttrsToList (n: v: { uuid = n; name = v; }) (if cfg.whitelist != null then cfg.whitelist else {}) ));

If you're gonna use `{}` as the default value if the whitelist is `null` as a default, you may as well make `{}` the default value of the whitelist and not have this `if` here.
