From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: fix quoted queries
Date: Fri, 09 Aug 2019 19:16:18 +0000
Message-ID: <66401.rc312615808@nixpkgs.nixlore.dev>
In-Reply-To: <66401.patch.18d176dc20ff@nixpkgs.nixlore.dev>
References: <66401@nixpkgs.nixlore.dev> <66401.patch.18d176dc20ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66401#discussion_r312615808
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -330,13 +330,13 @@ in
> [...]
> +              $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${database}'" | grep -q 1 || $PSQL -tAc 'CREATE DATABASE "${database}"'
>              '') cfg.ensureDatabases}
>            '' + ''
>              ${concatMapStrings (user: ''
>                $PSQL -tAc "SELECT 1 FROM pg_roles WHERE rolname='${user.name}'" | grep -q 1 || $PSQL -tAc "CREATE USER ${user.name}"
>                ${concatStringsSep "\n" (mapAttrsToList (database: permission: ''
> -                $PSQL -tAc "GRANT ${permission} ON ${database} TO ${user.name}"
> +                $PSQL -tAc 'GRANT ${permission} ON ${database} TO ${user.name}'

Should `${database}` be quoted here as well?
