From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set mysql socket path if mysql[i] or pdo_mysql support is enabled
Date: Sun, 23 Sep 2018 14:01:35 +0000
Message-ID: <47220.rc219699990@nixpkgs.nixlore.dev>
In-Reply-To: <47220.patch.baa04e4204b8@nixpkgs.nixlore.dev>
References: <47220@nixpkgs.nixlore.dev> <47220.patch.baa04e4204b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47220#discussion_r219699990
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -136,6 +136,7 @@ let
>        ++ optionals mysqliSupport [
>          "--with-mysqli=${if mysqlndSupport then "mysqlnd" else "${mysql.connector-c}/bin/mysql_config"}"
>        ]
> +      ++ optional ( pdo_mysqlSupport || mysqlSupport || mysqliSupport ) "--with-mysql-sock=/run/mysqld/mysqld.sock"

Nitpick: Can this be always set independent if mysql modules are enabled or not?
