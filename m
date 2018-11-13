From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Tue, 13 Nov 2018 22:45:09 +0000
Message-ID: <45412.rc233252443@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r233252443
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -36,6 +73,34 @@ in
> [...]
> +          these attributes take priority and are merged with
> +          defaultServerProperties
> +        '';
> +      };
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.minecraft-server;

Ahh, still the same issue, but this time with the default value. You need `defaultText = "pkgs.minecraft-server"` as well. (most likely)
