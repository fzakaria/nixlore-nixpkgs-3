From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx, postgresql: give corresponding groups permission to read
Date: Fri, 14 Sep 2018 19:36:35 +0000
Message-ID: <46670.rc217820794@nixpkgs.nixlore.dev>
In-Reply-To: <46670.patch.342cfaddf72f@nixpkgs.nixlore.dev>
References: <46670@nixpkgs.nixlore.dev> <46670.patch.342cfaddf72f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46670#discussion_r217820794
X-GitHub-Login: Mic92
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

This does not affect existing systems though. I would also add a chown without recursion below the if block.
