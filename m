From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquibase-3.5.3 (update) adding PostgreSQL support
Date: Tue, 19 Dec 2017 03:27:50 +0000
Message-ID: <32688.rc157657346@nixpkgs.nixlore.dev>
In-Reply-To: <32688.patch.495516f107e6@nixpkgs.nixlore.dev>
References: <32688@nixpkgs.nixlore.dev> <32688.patch.495516f107e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32688#discussion_r157657346
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11974,7 +11974,9 @@ with pkgs;
>      postgresql96
>      postgresql100;
>  
> -  postgresql_jdbc = callPackage ../servers/sql/postgresql/jdbc { };
> +    postgresql_jdbc = callPackage ../servers/sql/postgresql/jdbc {
> +      fetchMaven = callPackage ../development/java-modules/m2install.nix { };
> +    };

nitpick: should be dedented by two spaces.
