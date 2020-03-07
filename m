From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Sat, 07 Mar 2020 22:17:52 +0000
Message-ID: <80447.rc389316271@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc389249622@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc389249622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r389316271
X-GitHub-Login: aanderse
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

~~@Ma27 I don't understand what you mean by "reintroduce" - the issues @grahamc brought up have not been resolved by any approach mentioned so far.~~

After reading again I notice I misunderstood some points. The two approaches are similar - conditionally execute SQL in effect, so both seem fine to me I guess... not sure what @grahamc thinks :thinking:
