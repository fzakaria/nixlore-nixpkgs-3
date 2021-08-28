From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Sat, 28 Aug 2021 12:18:43 +0000
Message-ID: <66415.rc697862876@nixpkgs.nixlore.dev>
In-Reply-To: <66415.rc696574453@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.rc696574453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r697862876
X-GitHub-Login: aanderse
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

Perfect! Thanks for explanation.
