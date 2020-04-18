From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Sat, 18 Apr 2020 11:38:54 +0000
Message-ID: <84146.rc410686990@nixpkgs.nixlore.dev>
In-Reply-To: <84146.rc403501583@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev> <84146.rc403501583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#discussion_r410686990
X-GitHub-Login: aanderse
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

The intention is not to fix the situation you described, but instead push volatile db work off of nixos and onto the sysadmin.

To answer your question: release notes explaining to users what they need to do should be issued. A special mention of backups should also be mentioned.
