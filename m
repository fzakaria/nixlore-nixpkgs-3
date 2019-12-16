From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP]: PostgreSQL declarative databases
Date: Mon, 16 Dec 2019 17:18:27 +0000
Message-ID: <72365.rc358360727@nixpkgs.nixlore.dev>
In-Reply-To: <72365.rc357977423@nixpkgs.nixlore.dev>
References: <72365@nixpkgs.nixlore.dev> <72365.rc357977423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72365#discussion_r358360727
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -28,8 +28,86 @@ in
> [...]
> +            <link xlink:href="https://www.postgresql.org/docs/current/manage-ag-createdb.html">Creating a Database</link>,
> +            <link xlink:href="https://www.postgresql.org/docs/current/sql-reassign-owned.html">REASSIGN OWNED</link>
> +            and
> +            <link xlink:href="https://www.postgresql.org/docs/current/sql-alterdatabase.html">ALTER DATABASE</link>
> +            for more details.
> +          '';
> +        };
> +        extensions = mkOption {

Hm, that doesn't sound right. I'd have to test this myself to confirm, but if that's true, the documentation is plain wrong. Refer to https://www.postgresql.org/docs/current/sql-createextension.html - the first sentence is `CREATE EXTENSION loads a new extension into the current database.`
