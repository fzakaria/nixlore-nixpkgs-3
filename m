From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Mon, 05 Aug 2019 09:17:09 +0000
Message-ID: <65222.rc310509835@nixpkgs.nixlore.dev>
In-Reply-To: <65222.rc310498022@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.rc310498022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r310509835
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14653,8 +14653,18 @@ in
> [...]
>    rpcbind = callPackage ../servers/rpcbind { };
>  
> -  mariadb = callPackage ../servers/sql/mariadb {
> +  libmysql = mariadb-connector-c;
> +  mariadb-connector-c = mariadb-connector-c_2_3;
> +  mariadb-connector-c_2_3 = callPackage ../servers/sql/mariadb/connector-c/2_3.nix { };
> +  mariadb-connector-c_3_0 = callPackage ../servers/sql/mariadb/connector-c/3_0.nix { };
> +  mariadb-connector-c_3_1 = callPackage ../servers/sql/mariadb/connector-c/3_1.nix { };

You can only build a subset in `nix-review` by using the `-p` option:
https://github.com/Mic92/nix-review#only-building-a-subset-of-packages
