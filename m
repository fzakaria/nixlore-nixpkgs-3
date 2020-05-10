From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.22 -> 10.4.12
Date: Sun, 10 May 2020 18:55:48 +0000
Message-ID: <86900.rc422684789@nixpkgs.nixlore.dev>
In-Reply-To: <86900.patch.dde9810bd895@nixpkgs.nixlore.dev>
References: <86900@nixpkgs.nixlore.dev> <86900.patch.dde9810bd895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86900#discussion_r422684789
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15847,8 +15847,8 @@ in
>    mariadb-connector-c = mariadb-connector-c_3_1;
>    mariadb-connector-c_3_1 = callPackage ../servers/sql/mariadb/connector-c/3_1.nix { };
>  
> -  mariadb-galera = mariadb-galera_25;
> -  mariadb-galera_25 = callPackage ../servers/sql/mariadb/galera/25.nix {
> +  mariadb-galera = mariadb-galera_26;
> +  mariadb-galera_26 = callPackage ../servers/sql/mariadb/galera/26.nix {

Why do we provide `mariadb-galera_*` here?

What's the usecase? If we want to provide users with a way to stick to the old version, then it shouldn't be removed.

If we don't provide this option, there's not much of a point in a "versioned" attribute.

I'd propose to just leave the `mariadb-galera` attribute, and add an alias to `aliases.nix`.
