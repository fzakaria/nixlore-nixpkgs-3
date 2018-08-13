From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.2.17 -> 10.3.15
Date: Mon, 13 Aug 2018 20:04:26 +0000
Message-ID: <44343.rc209740247@nixpkgs.nixlore.dev>
In-Reply-To: <44343.rc209735792@nixpkgs.nixlore.dev>
References: <44343@nixpkgs.nixlore.dev> <44343.rc209735792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44343#discussion_r209740247
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -50,39 +50,37 @@ common = rec { # attributes common to both builds
> [...]
> -    "-DDEFAULT_CHARSET=utf8"
> -    "-DDEFAULT_COLLATION=utf8_general_ci"
> +    "-DDEFAULT_CHARSET=utf8mb4"
> +    "-DDEFAULT_COLLATION=utf8mb4_unicode_ci"
>      "-DSECURITY_HARDENED=ON"
>  
> -    "-DMYSQL_UNIX_ADDR=/run/mysqld/mysqld.sock"
> +    "-DINSTALL_UNIX_ADDRDIR=/run/mysqld/mysqld.sock"

Yes. If not specified "MYSQL_UNIX_ADDR" is used INSTALL_UNIX_ADDRDIR
https://github.com/MariaDB/server/blob/10.3/cmake/install_layout.cmake#L252-L254
