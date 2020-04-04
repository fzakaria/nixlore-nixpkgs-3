From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Sat, 04 Apr 2020 18:33:19 +0000
Message-ID: <84146.rc403501583@nixpkgs.nixlore.dev>
In-Reply-To: <84146.patch.82db5a5e7b78@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev> <84146.patch.82db5a5e7b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#discussion_r403501583
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -108,77 +114,35 @@ in
> [...]
> +          <itemizedlist>
> +            <listitem><para>creating databases</para></listitem>
> +            <listitem><para>creating local accounts with socket authentication</para></listitem>
> +            <listitem><para>granting certain permissions on a database</para></listitem>
> +          </itemizedlist>
> +          <para>
> +            See https://stackoverflow.com/a/18389184 for suggestions on writing idempotent sql
> +            statements for PostgreSQL.

Please correct me if I'm wrong, but this wouldn't fix issues like changed collation requirements for databases (as it happened with `matrix-synapse`), right?

Or in other words, what would happen, if
* the collation of a database has to be changed
* the module-author of an arbitrary service modifies the sql statement in `services.postgresql.statements`
* a user deploys this configuration to a server with an existing database

?
