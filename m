From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: support 0750 for data directory
Date: Wed, 24 Jul 2019 05:35:53 +0000
Message-ID: <65245.rc306633531@nixpkgs.nixlore.dev>
In-Reply-To: <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
References: <65245@nixpkgs.nixlore.dev> <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65245#discussion_r306633531
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -287,17 +327,17 @@ in
> [...]
>            ''; # */
>  
>          script =
>            ''
>              # Initialise the database.
>              if ! test -e ${cfg.dataDir}/PG_VERSION; then
> -              initdb -U ${cfg.superUser}
> +              initdb -U ${cfg.superUser} ${lib.concatStringsSep " " cfg.initdbFlags}

Combining flags here is more explicit.
Nitpick: `lib.` is also not necessary.

```suggestion
              initdb -U ${cfg.superUser} \
                ${optionalString cfg.groupAccess "--allow-group-access"} \
                ${concatStringsSep " " cfg.initdbFlags}
```
