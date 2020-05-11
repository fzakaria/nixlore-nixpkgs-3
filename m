From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.22 -> 10.4.12
Date: Mon, 11 May 2020 12:20:45 +0000
Message-ID: <86900.rc422999186@nixpkgs.nixlore.dev>
In-Reply-To: <86900.rc422957515@nixpkgs.nixlore.dev>
References: <86900@nixpkgs.nixlore.dev> <86900.rc422957515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86900#discussion_r422999186
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -61,6 +61,19 @@
> [...]
> +      MariaDB has been updated to 10.4, MariaDB Galera to 26.4.
> +      Before you upgrade, it would be best to take a backup of your database.
> +      For MariaDB Galera Cluster, see <link xlink:href="https://mariadb.com/kb/en/upgrading-from-mariadb-103-to-mariadb-104-with-galera-cluster/">Upgrading
> +      from MariaDB 10.3 to MariaDB 10.4 with Galera Cluster</link> instead.
> +      Before doing the upgrade read <link xlink:href="https://mariadb.com/kb/en/upgrading-from-mariadb-103-to-mariadb-104/#incompatible-changes-between-103-and-104">Incompatible
> +      Changes Between 10.3 and 10.4</link>.
> +      MariaDB 10.4 introduces a number of changes to the authentication process, intended to make things easier and more
> +      intuitive. See <link xlink:href="https://mariadb.com/kb/en/authentication-from-mariadb-104/">Authentication from MariaDB 10.4</link>.

These changes appeared in 10.4.
Not worked this command:
```
sudo -u testuser mysql -u root
```
Error:
```
ERROR 1698 (28000): Access denied for user 'root'@'localhost'
```
By default, `mysql_install_db` creates two user and used `unix_socket` authentication:
```
CREATE USER root@localhost IDENTIFIED VIA unix_socket OR mysql_native_password USING 'invalid'
CREATE USER mysql@localhost IDENTIFIED VIA unix_socket OR mysql_native_password USING 'invalid'
```
