From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set mysql socket path if mysql[i] or pdo_mysql support is enabled
Date: Sun, 23 Sep 2018 14:56:05 +0000
Message-ID: <47220.rc219701460@nixpkgs.nixlore.dev>
In-Reply-To: <47220.rc219699990@nixpkgs.nixlore.dev>
References: <47220@nixpkgs.nixlore.dev> <47220.rc219699990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47220#discussion_r219701460
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -136,6 +136,7 @@ let
>        ++ optionals mysqliSupport [
>          "--with-mysqli=${if mysqlndSupport then "mysqlnd" else "${mysql.connector-c}/bin/mysql_config"}"
>        ]
> +      ++ optional ( pdo_mysqlSupport || mysqlSupport || mysqliSupport ) "--with-mysql-sock=/run/mysqld/mysqld.sock"

Most configure flags are set conditionally on the *Support arguments - I didn't want to clutter the configure output with flags that aren't used.
