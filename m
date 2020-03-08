From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Sun, 08 Mar 2020 17:27:09 +0000
Message-ID: <80447.rc389389158@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc389249622@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc389249622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r389389158
X-GitHub-Login: mguentner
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

This PR is now open since 19 days and stalled because of @grahamc 's opinion on `ensureDatabases`. 

> I would prefer to not see this part of this PR merge.
-- @grahamc 

This is clearly resolved. We cannot guarantee the state of postgresql. State may change outside of Nix's control, whether we like it or not. We will and should not solve this issue here.
Can we please get this into master and backport this to 19.09 already?

@Ma27 I will ping you concerning the SQL stanza.
