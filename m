From: "Oro" <Oro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mindustry: init
Date: Sat, 09 May 2020 16:14:33 +0000
Message-ID: <85634.rc422515146@nixpkgs.nixlore.dev>
In-Reply-To: <85634.rc422408925@nixpkgs.nixlore.dev>
References: <85634@nixpkgs.nixlore.dev> <85634.rc422408925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85634#discussion_r422515146
X-GitHub-Login: Oro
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

Removed, thanks! Might make more sense if we also allow mods and maps to be included later on, but not currently as far as I can tell.
