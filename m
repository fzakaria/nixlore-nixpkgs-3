From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-c: 3.1.2 -> 3.1.4
Date: Wed, 23 Oct 2019 09:52:38 +0000
Message-ID: <71776.rc337953263@nixpkgs.nixlore.dev>
In-Reply-To: <71776.rc337937136@nixpkgs.nixlore.dev>
References: <71776@nixpkgs.nixlore.dev> <71776.rc337937136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71776#discussion_r337953263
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

ls -lah ./result/lib/mariadb
```
итого 459K
dr-xr-xr-x 3 root root   10 янв  1  1970 .
dr-xr-xr-x 4 root root    5 янв  1  1970 ..
-r--r--r-- 1 root root 511K янв  1  1970 libmariadbclient.a
lrwxrwxrwx 1 root root   15 янв  1  1970 libmariadb.so -> libmariadb.so.3
-r-xr-xr-x 1 root root 396K янв  1  1970 libmariadb.so.3
lrwxrwxrwx 1 root root   18 янв  1  1970 libmysqlclient.a -> libmariadbclient.a
lrwxrwxrwx 1 root root   18 янв  1  1970 libmysqlclient_r.a -> libmariadbclient.a
lrwxrwxrwx 1 root root   15 янв  1  1970 libmysqlclient_r.so -> libmariadb.so.3
lrwxrwxrwx 1 root root   15 янв  1  1970 libmysqlclient.so -> libmariadb.so.3
dr-xr-xr-x 2 root root    9 янв  1  1970 plugin
```
