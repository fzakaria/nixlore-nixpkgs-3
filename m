From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Sat, 02 Feb 2019 18:42:01 +0000
Message-ID: <45412.rc253274311@nixpkgs.nixlore.dev>
In-Reply-To: <45412.rc233252443@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.rc233252443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r253274311
X-GitHub-Login: costrouc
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

Fixed.
