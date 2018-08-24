From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Fri, 24 Aug 2018 18:51:13 +0000
Message-ID: <45412.rc212722772@nixpkgs.nixlore.dev>
In-Reply-To: <45412.rc212683832@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.rc212683832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r212722772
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

So I will need to double check but I know that Minecraft requires that `server.properties` is writable. I was running into issues when I symlinked all of the files. I'll get back to you on that
