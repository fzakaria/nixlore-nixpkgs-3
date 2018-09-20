From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Thu, 20 Sep 2018 17:05:15 +0000
Message-ID: <45412.rc219244286@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r219244286
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -61,13 +143,26 @@ in
> [...]
> +        ln -sf ${eulaFile} eula.txt
> +        ${if cfg.whitelist != null then "ln -sf ${whitelistFile} whitelist.json" else ""}
> +
> +        # create backup of original server.properties
> +        if [ -f "server.properties" ]; then
> +            cp -n server.properties server.properties.old
> +        fi
> +        cp ${serverPropertiesFile} server.properties

You can just use `cp -b ${serverPropertiesFile} server.properties`. The `-b` automatically backups the old file if it exists.
