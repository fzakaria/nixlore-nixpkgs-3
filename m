From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Sat, 02 Feb 2019 18:41:53 +0000
Message-ID: <45412.rc253274289@nixpkgs.nixlore.dev>
In-Reply-To: <45412.rc233253649@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.rc233253649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r253274289
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -4,6 +4,37 @@ with lib;
> [...]
> +  # these are the minimum required for opening correct ports
> +  defaultServerProperties = {
> +    enable-query = false;
> +    enable-rcon = false;
> +    "query.port" = 25565;
> +    "rcon.port" = 25575;
> +    server-port = 25565;
> +  };

Fixed.
