From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Sat, 25 Aug 2018 07:35:48 +0000
Message-ID: <45412.rc212791732@nixpkgs.nixlore.dev>
In-Reply-To: <45412.rc212683832@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.rc212683832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r212791732
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -61,13 +286,20 @@ in
>        serviceConfig.User    = "minecraft";
>        script = ''
>          cd ${cfg.dataDir}
> +
> +        cp ${eulaFile} eula.txt
> +        cp ${whitelistFile} whitelist.json

It seems the ```server.properties``` only needs to be writable if it's missing or incomplete.

Taken from https://minecraft.gamepedia.com/Server.properties
If the server.properties file does not list all properties (such as if a new version of the server adds new properties, or if the file does not exist), then on startup the server will rewrite the server.properties file with the new properties listed and set them to their default values.

So maybe there are yet to be documented properties for the 1.13 version, that were missing?
