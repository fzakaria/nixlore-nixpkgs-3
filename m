From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Document postgresql upgrade
Date: Mon, 16 Mar 2020 17:57:28 +0000
Message-ID: <82739.rc393210680@nixpkgs.nixlore.dev>
In-Reply-To: <82739.patch.a723672c20f9@nixpkgs.nixlore.dev>
References: <82739@nixpkgs.nixlore.dev> <82739.patch.a723672c20f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82739#discussion_r393210680
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
> @@ -63,25 +53,83 @@ Type "help" for help.
> [...]
> +   <listitem>
> +    <para>
> +     Change postgresql package in NixOS configuration to the one you were upgrading to, and change <literal>dataDir</literal> to the one you have migrated to. Rebuild NixOS. This should start new postgres using upgraded data directory.
> +    </para>
> +   </listitem>
> +   <listitem>
> +    <para>
> +     After upgrade you may want to <literal>ANALYZE</literal> new db.

It is worth mentioning the two scripts `pg_upgrade` created here in new db dir? (analyze_new_cluster.sh and delete_old_cluster.sh)
