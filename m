From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Sun, 03 Feb 2019 01:25:02 +0000
Message-ID: <45412.rc253284062@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r253284062
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -4,49 +4,167 @@ with lib;
> [...]
> +
> +  rconPort = if cfg.serverProperties.enable-rcon or false
> +    then cfg.serverProperties."rcon.port" or 25575
> +    else null;
> +
> +  queryPort = if cfg.serverProperties.enable-query or false
> +    then cfg.serverProperties."query.port" or 25565
> +    else null;

I figured we don't even need to incorporate these default values into `serverProperties` and indirectly set open ports via that. Just doing the port detection like this works really well.
