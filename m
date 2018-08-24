From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Fri, 24 Aug 2018 18:03:08 +0000
Message-ID: <45412.rc212709653@nixpkgs.nixlore.dev>
In-Reply-To: <45412.rc212683832@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.rc212683832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r212709653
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

In general, i learned right now, it is better to force symlink those configuration files to the ```/nix/store``` because then it is clear that the state of these files is managed by nix. (Given the config files do not need to be writable by the minecraft server, of course)

And for notifying anybody who attempts to update the service to the managed config version, one could fail the service if the file exists and is not a symlink already. (which is a bad hack but i can't think of a better idea right now)
