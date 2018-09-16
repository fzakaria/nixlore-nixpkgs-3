From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx, postgresql: give corresponding groups permission to read
Date: Sun, 16 Sep 2018 09:04:29 +0000
Message-ID: <46670.rc217907285@nixpkgs.nixlore.dev>
In-Reply-To: <46670.rc217820794@nixpkgs.nixlore.dev>
References: <46670@nixpkgs.nixlore.dev> <46670.rc217820794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46670#discussion_r217907285
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -208,7 +208,7 @@ in
>            ''
>              # Create data directory.
>              if ! test -e ${cfg.dataDir}/PG_VERSION; then
> -              mkdir -m 0700 -p ${cfg.dataDir}
> +              mkdir -m 0750 -p ${cfg.dataDir}

Sadly postgresql doesn't like it: `FATAL:  data directory "/var/db/postgresql-10.0" has group or world access`
