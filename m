From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Mon, 12 Nov 2018 23:21:14 +0000
Message-ID: <45412.rc232846068@nixpkgs.nixlore.dev>
In-Reply-To: <45412.rc232845181@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.rc232845181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r232846068
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -36,6 +73,34 @@ in
> [...]
> +          defaultServerProperties
> +        '';
> +      };
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.minecraft-server;
> +        example = pkgs.minecraft-server_1_12_2;

Great point and glad to have learned that. Fixed.
