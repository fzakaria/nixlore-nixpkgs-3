From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Thu, 26 Aug 2021 12:13:46 +0000
Message-ID: <66415.rc696569704@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.978e73e5f4a5@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.978e73e5f4a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r696569704
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/crossfire-server.nix b/nixos/modules/services/games/crossfire-server.nix
> @@ -0,0 +1,121 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users.users.crossfire = {
> +      description     = "Crossfire server daemon user";
> +      home            = cfg.runtimeDir;
> +      createHome      = true;

Please use `StateDirectory` or `tmpfiles` instead. See https://github.com/NixOS/nixpkgs/pull/115332#issuecomment-792287827 for details.
