From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 27 Aug 2021 21:45:34 +0000
Message-ID: <66415.rc697735032@nixpkgs.nixlore.dev>
In-Reply-To: <66415.rc696574453@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.rc696574453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r697735032
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/crossfire-server.nix b/nixos/modules/services/games/crossfire-server.nix
> @@ -0,0 +1,121 @@
> [...]
> +        Restart = "always";
> +        User = "crossfire";
> +        WorkingDirectory = cfg.runtimeDir;
> +      };
> +
> +      preStart = ''
> +        if [ ! -e ${cfg.runtimeDir}/bookarch ]; then
> +          ${pkgs.rsync}/bin/rsync -a --chmod=u=rwX,go=rX \

New archetypes/maps will be added, as those are read out of the nix store. What this startup script is meant to accomplish is copy the skeleton versions of the files the server needs to be able to *write* at runtime into the state dir; at least some of them won't be created automatically by the server, so if they aren't present it won't start up at all.

On server upgrade the prior existence of the `bookarch` file will inhibit this copy, which is good, as otherwise it would overwrite a lot of server state -- probably not account data, but stuff like the banlist, server high scores and mail file, player-created books, etc.

I've added an explanatory comment.
