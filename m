From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Sat, 12 May 2018 15:18:14 +0000
Message-ID: <38698.rc187775352@nixpkgs.nixlore.dev>
In-Reply-To: <38698.patch.a1d18b73a338@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev> <38698.patch.a1d18b73a338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#discussion_r187775352
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -164,16 +201,46 @@ in
> [...]
>        # systems!
> -      mkDefault (if versionAtLeast config.system.stateVersion "17.09" then pkgs.postgresql96
> -            else if versionAtLeast config.system.stateVersion "16.03" then pkgs.postgresql95
> -            else pkgs.postgresql94);
> +      mkDefault (if versionAtLeast config.system.stateVersion "18.09" then pkgs.postgresql10Packages
> +            else if versionAtLeast config.system.stateVersion "17.09" then pkgs.postgresql96Packages
> +            else if versionAtLeast config.system.stateVersion "16.03" then pkgs.postgresql95Packages
> +            else pkgs.postgresql94Packages);

Can this be made dependent on `cfg.package.version` instead of `config.system.stateVersion`?
