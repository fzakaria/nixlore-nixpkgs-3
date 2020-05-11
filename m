From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.22 -> 10.4.12
Date: Mon, 11 May 2020 10:57:19 +0000
Message-ID: <86900.rc422957515@nixpkgs.nixlore.dev>
In-Reply-To: <86900.patch.a4c7e0f502be@nixpkgs.nixlore.dev>
References: <86900@nixpkgs.nixlore.dev> <86900.patch.a4c7e0f502be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86900#discussion_r422957515
X-GitHub-Login: flokli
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

As a NixOS user upgrading to 20.09, I still don't grok what these "number of changes to the authentication process" now effectively mean for me.

I assume I can't do `sudo -u testuser mysql -u testuser -e 'use testdb; select test_id from db1;' -N` anymore, which is why you updated the test. My question is, was this already the case with mariadb 10.3.22?
