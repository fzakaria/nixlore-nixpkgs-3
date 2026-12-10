From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Thu, 10 Dec 2026 11:33:26 +0000
Message-ID: <597271.rc4871617430@nixpkgs.nixlore.dev>
In-Reply-To: <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4871617430
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210113326.bD9waN1loV3pAwDqXd87E1QSvPbfs2-ZS5exJU66J2g@z>

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -6,38 +6,78 @@
> [...]
>      };
> 
> -    port = lib.mkOption {
> -      type = lib.types.port;
> -      default = 8080;
> -      description = "Port that lk-jwt-service should listen on.";
> +    environmentFile = lib.mkOption {
> +      type = lib.types.nullOr (lib.types.pathWith { inStore = false; });

the systemd option can also carry a list of paths
