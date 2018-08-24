From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Fri, 24 Aug 2018 17:01:23 +0000
Message-ID: <45412.rc212691900@nixpkgs.nixlore.dev>
In-Reply-To: <45412.rc212683832@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.rc212683832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r212691900
X-GitHub-Login: costrouc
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

It absolutely overwrites the files. Maybe a nicer approach would be to copy the originals to `<filename>.old`?

In my opinion `eula.txt` makes sense to always write by default since it allows the server to start automatically without any configuration and its really only writing `eula=true`.  The current default does not start without agreeing to the eula manually.

However I agree that for `whitelist.json` and `server.properties`  overwriting may not be the best first choice. I could change the option whitelist to have a default value of null in which case `whitelist.json` will not be written which solves this issue.

 `server.properties` is a bit trickier. This is because `server.properties` has some networking configuration server ip, minecraft port, enable query, query port, enable rcon, rcon port, rcon password. These ports are needed to enable the correct firewall settings. These settings are what NixOS was designed for thus I really believe that NixOS should be controlling this. So im split on this file and how to correctly handle it. What are your thoughts?
