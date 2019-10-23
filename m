From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-c: 3.1.2 -> 3.1.4
Date: Wed, 23 Oct 2019 09:51:18 +0000
Message-ID: <71776.rc337952528@nixpkgs.nixlore.dev>
In-Reply-To: <71776.rc337937136@nixpkgs.nixlore.dev>
References: <71776@nixpkgs.nixlore.dev> <71776.rc337937136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71776#discussion_r337952528
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
> @@ -39,10 +40,6 @@ stdenv.mkDerivation {
>      ln -sv mariadb_config $out/bin/mysql_config
>      ln -sv mariadb $out/lib/mysql
>      ln -sv mariadb $out/include/mysql
> -    ln -sv libmariadbclient.a $out/lib/mariadb/libmysqlclient.a
> -    ln -sv libmariadbclient.a $out/lib/mariadb/libmysqlclient_r.a
> -    ln -sv libmariadb.so $out/lib/mariadb/libmysqlclient.so
> -    ln -sv libmariadb.so $out/lib/mariadb/libmysqlclient_r.so

"-DWITH_MYSQLCOMPAT=ON" - this option automatically creates symlinks.
