From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: support 0750 for data directory
Date: Wed, 24 Jul 2019 20:19:47 +0000
Message-ID: <65245.rc307002790@nixpkgs.nixlore.dev>
In-Reply-To: <65245.rc306633531@nixpkgs.nixlore.dev>
References: <65245@nixpkgs.nixlore.dev> <65245.rc306633531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65245#discussion_r307002790
X-GitHub-Login: danbst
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

I see your point. I'll stick to module-system style though, it's not that bad.

I'll remove `lib.`
