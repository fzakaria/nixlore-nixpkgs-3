From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mariadb: 10.2.9 -> 10.2.11
Date: Thu, 28 Dec 2017 10:46:06 +0000
Message-ID: <32928.rc158926946@nixpkgs.nixlore.dev>
In-Reply-To: <32928@nixpkgs.nixlore.dev>
References: <32928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32928#discussion_r158926946
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/akonadi/default.nix b/pkgs/applications/kde/akonadi/default.nix
> @@ -20,10 +23,10 @@ mkDerivation {
> [...]
> -    ''-DNIXPKGS_MYSQL_MYSQLD="${lib.getBin mysql}/bin/mysqld"''
> -    ''-DNIXPKGS_MYSQL_MYSQLADMIN="${lib.getBin mysql}/bin/mysqladmin"''
> -    ''-DNIXPKGS_MYSQL_MYSQL_INSTALL_DB="${lib.getBin mysql}/bin/mysql_install_db"''
> -    ''-DNIXPKGS_MYSQL_MYSQLCHECK="${lib.getBin mysql}/bin/mysqlcheck"''
> +    ''-DNIXPKGS_MYSQL_MYSQLD="${mysql}/bin/mysqld"''
> +    ''-DNIXPKGS_MYSQL_MYSQLADMIN="${mysql}/bin/mysqladmin"''
> +    ''-DNIXPKGS_MYSQL_MYSQL_INSTALL_DB="${mysql}/bin/mysql_install_db"''
> +    ''-DNIXPKGS_MYSQL_MYSQLCHECK="${mysql}/bin/mysqlcheck"''

I won't include this one as it might very well be that we add a bin output to mysql in the future.
