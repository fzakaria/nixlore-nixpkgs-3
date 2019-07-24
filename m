From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: support 0750 for data directory
Date: Wed, 24 Jul 2019 06:07:22 +0000
Message-ID: <65245.rc306639870@nixpkgs.nixlore.dev>
In-Reply-To: <65245.rc306633354@nixpkgs.nixlore.dev>
References: <65245@nixpkgs.nixlore.dev> <65245.rc306633354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65245#discussion_r306639870
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -249,8 +285,12 @@ in
> [...]
> -      mkDefault (if versionAtLeast config.system.stateVersion "17.09" then "/var/lib/postgresql/${config.services.postgresql.package.psqlSchema}"
> -                 else "/var/db/postgresql");
> +      mkDefault (if versionAtLeast config.system.stateVersion "17.09"
> +                  then "/var/lib/postgresql/${cfg.package.psqlSchema}"
> +                  else "/var/db/postgresql");
> +
> +    services.postgresql.initdbFlags =
> +      mkDefault (lib.optional cfg.groupAccess "--allow-group-access");

Indeed, thanks! I really shoud use `mkBefore` instead:
```
# nix repl ./lib
nix-repl> (evalModules { modules = [ 
                   { options.bla = mkOption { type = with types; listOf int; }; 
                     config.bla = mkBefore [1]; 
                   } 
                   { bla = [2];  } 
               ]; }).config.bla
[ 1 2 ]
```
Will change test.
