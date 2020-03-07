From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Sat, 07 Mar 2020 17:52:47 +0000
Message-ID: <80447.rc389299946@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc389249622@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc389249622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r389299946
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -669,30 +669,43 @@ in {
> [...]
> +            ${pg.package}/bin/createdb \
> +            --owner=${cfg.database_user} \
> +            --encoding=UTF8 \
> +            --lc-collate=C \
> +            --lc-ctype=C \
> +            --template=template0 \
> +            ${cfg.database_name}
> +          touch "${cfg.dataDir}/db-created"

Wouldn't we reintroduce the issues @grahamc expressed with `ensure*`?
