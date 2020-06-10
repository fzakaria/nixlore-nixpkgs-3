From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Wed, 10 Jun 2020 07:18:41 +0000
Message-ID: <87833.rc437909091@nixpkgs.nixlore.dev>
In-Reply-To: <87833.rc437811894@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev> <87833.rc437811894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#discussion_r437909091
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -89,6 +89,14 @@ services.mysql.initialScript = pkgs.writeText "mariadb-init.sql" ''
> [...]
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      MySQL server is now started with additional sandbox/hardening options. To allow reading the directory <literal>/home</literal> from MySQL (function LOAD DATA INFILE) use
> +<programlisting>
> +systemd.services.mysql.serviceConfig.ProtectHome = "read-only";
> +</programlisting>

Thanks, update release notes.
