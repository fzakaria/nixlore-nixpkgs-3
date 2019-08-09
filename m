From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: fix quoted queries
Date: Fri, 09 Aug 2019 19:19:28 +0000
Message-ID: <66401.rc312616727@nixpkgs.nixlore.dev>
In-Reply-To: <66401.rc312615808@nixpkgs.nixlore.dev>
References: <66401@nixpkgs.nixlore.dev> <66401.rc312615808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66401#discussion_r312616727
X-GitHub-Login: eadwu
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

Not really sure about the syntax but I just switched the double to single quotes since based on the snippet below it would end up being something like `"DATABASE a.b.c"` which I'm not sure if it's valid or not.
```
  services.postgresql = {
      ensureDatabases = [ database ];
      ensureUsers = [
        { name = user;
          ensurePermissions = { "DATABASE \"${database}\"" = "ALL PRIVILEGES"; }; }
      ];
    };
```
