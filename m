From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mindustry: init
Date: Fri, 08 May 2020 22:46:19 +0000
Message-ID: <85634.rc422408925@nixpkgs.nixlore.dev>
In-Reply-To: <85634.patch.90cb761dcae4@nixpkgs.nixlore.dev>
References: <85634@nixpkgs.nixlore.dev> <85634.patch.90cb761dcae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85634#discussion_r422408925
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/mindustry.nix b/nixos/modules/services/games/mindustry.nix
> @@ -0,0 +1,115 @@
> [...]
> +      game-map = mkOption {
> +        type = types.nullOr types.str;
> +        default = "";
> +        description = ''
> +          The map that mindustry-server should host. Leaving both game-mode and game-map empty results in a random survival map.
> +        '';
> +      };
> +      stateDirName = mkOption {

Given this uses `DynamicUser` this option didn't seem very useful. I would recommend simply hard coding to `/var/lib/mindustry`.
