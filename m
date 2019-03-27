From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documize-community: init at 2.2.1
Date: Wed, 27 Mar 2019 08:03:15 +0000
Message-ID: <58398.rc269441076@nixpkgs.nixlore.dev>
In-Reply-To: <58398.patch.acbb74ed18c5@nixpkgs.nixlore.dev>
References: <58398@nixpkgs.nixlore.dev> <58398.patch.acbb74ed18c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58398#discussion_r269441076
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/documize.nix b/nixos/modules/services/web-apps/documize.nix
> @@ -0,0 +1,67 @@
> [...]
> +        example = "host=localhost port=5432 sslmode=disable user=admin password=secret dbname=documize";
> +        description = ''
> +          The DB connection string to use for the database.
> +        '';
> +      };
> +
> +      dbtype = mkOption {
> +        type = types.enum [ "postgresql" "percona" "mariadb" "postgresql" ];

should one of those two `postgresql`s be `mysql`?
