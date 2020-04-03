From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Fri, 03 Apr 2020 08:51:35 +0000
Message-ID: <84146.rc402850501@nixpkgs.nixlore.dev>
In-Reply-To: <84146.patch.82db5a5e7b78@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev> <84146.patch.82db5a5e7b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#discussion_r402850501
X-GitHub-Login: danbst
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

```suggestion
            $PSQL -qAtf ${statementsSql}
```
This will suppress all the unneeded formatting and output will be tidy.
