From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Sun, 13 May 2018 20:41:39 +0000
Message-ID: <38698.rc187812778@nixpkgs.nixlore.dev>
In-Reply-To: <38698.rc187775352@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev> <38698.rc187775352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#discussion_r187812778
X-GitHub-Login: thoughtpolice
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

The intent is that e.g. if you were on NixOS 16.03, and you upgrade to NixOS 17.09, you should keep using PostgreSQL 9.5, because 9.6 is not on-disk compatible, and breaking your database across an upgrade isnt friendly. This is because when you installed NixOS, the (16.03) installer explicitly sets `stateVersion = "16.03"` in `configuration.nix` by default, and *that should not be changed* even beyond upgrades.

I might be misunderstanding what you mean, of course (a diff would be helpful if that's the case!). But otherwise, this logic must remain to not break already-installed databases.
