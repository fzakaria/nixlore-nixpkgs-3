From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Fri, 05 Jun 2020 11:41:34 +0000
Message-ID: <87833.rc435865394@nixpkgs.nixlore.dev>
In-Reply-To: <87833.patch.df7e52814d8d@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev> <87833.patch.df7e52814d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#discussion_r435865394
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -83,6 +83,14 @@ services.mysql.initialScript = pkgs.writeText "mariadb-init.sql" ''
>        When MariaDB data directory is just upgraded (not initialized), the users are not created or modified.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      MySQL server is now started with additional sandbox/hardening options. To allow reading the directory <literal>/home</literal> from MySQL (function LOAD DATA INFILE) use
> +<programlisting>
> +systemd.services.nysql.serviceConfig.ProtectHome = "read-only";

```suggestion
systemd.services.mysql.serviceConfig.ProtectHome = "read-only";
```
