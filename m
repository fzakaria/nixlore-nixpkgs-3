From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.22 -> 10.4.12
Date: Sun, 10 May 2020 12:27:04 +0000
Message-ID: <86900.rc422638509@nixpkgs.nixlore.dev>
In-Reply-To: <86900.patch.a4c7e0f502be@nixpkgs.nixlore.dev>
References: <86900@nixpkgs.nixlore.dev> <86900.patch.a4c7e0f502be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86900#discussion_r422638509
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -61,6 +61,18 @@
> [...]
>     </listitem>
> +   <listitem>
> +    <para>
> +      MariaDB has been updated to 10.4, MariaDB Galera to 26.4.
> +      Before you upgrade, it would be best to take a backup of your database.
> +      For MariaDB Galera Cluster, see <link xlink:href="https://mariadb.com/kb/en/upgrading-from-mariadb-103-to-mariadb-104-with-galera-cluster/">Upgrading
> +      from MariaDB 10.3 to MariaDB 10.4 with Galera Cluster</link> instead.
> +      Before doing the upgrade read <link xlink:href="https://mariadb.com/kb/en/upgrading-from-mariadb-103-to-mariadb-104/#incompatible-changes-between-103-and-104">Incompatible

It might be worth explicitly stating (in bold) the user will need to run `mysql_upgrade` after upgrading, even though this is included in upstream documentation. Since NixOS is not entirely consistent about running migrations some users may assume this was already done for them.
