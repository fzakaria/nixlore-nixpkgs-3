From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Sat, 18 Apr 2020 11:42:55 +0000
Message-ID: <84146.rc410687356@nixpkgs.nixlore.dev>
In-Reply-To: <84146.rc403500827@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev> <84146.rc403500827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#discussion_r410687356
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -350,17 +315,8 @@ in
> [...]
> -            ${concatMapStrings (user: ''
> -              $PSQL -tAc "SELECT 1 FROM pg_roles WHERE rolname='${user.name}'" | grep -q 1 || $PSQL -tAc 'CREATE USER "${user.name}"'
> -              ${concatStringsSep "\n" (mapAttrsToList (database: permission: ''
> -                $PSQL -tAc 'GRANT ${permission} ON ${database} TO "${user.name}"'
> -              '') user.ensurePermissions)}
> -            '') cfg.ensureUsers}
> +
> +            $PSQL -f ${statementsSql}

Maybe. It gives less flexibility if we do that. I assume the desired outcome is more reliability? We don't want to advertise this whole thing as reliable, so maybe leave wrapping in a transaction to people who use the `statements` option. Since everything should be idempotent in theory transaction shouldn't be required...
