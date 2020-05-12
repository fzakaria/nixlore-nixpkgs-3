From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.22 -> 10.4.12
Date: Tue, 12 May 2020 10:15:03 +0000
Message-ID: <86900.rc423621885@nixpkgs.nixlore.dev>
In-Reply-To: <86900.rc423616841@nixpkgs.nixlore.dev>
References: <86900@nixpkgs.nixlore.dev> <86900.rc423616841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86900#discussion_r423621885
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -61,6 +61,28 @@
> [...]
> +      the traditional mysql_native_password plugin method, one must run the following:
> +<programlisting>
> +services.mysql.initialScript = pkgs.writeText "mariadb-init.sql" ''
> +  ALTER USER root@localhost IDENTIFIED VIA mysql_native_password USING PASSWORD("verysecret");
> +'';
> +</programlisting>
> +      When MariaDB data directory is just upgraded (not initialized), the users are not created or modified.
> +      After the upgrade you will need to run <literal>mysql_upgrade</literal>.

Fixed.
