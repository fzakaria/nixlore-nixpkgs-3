From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Sat, 04 Nov 2017 03:15:55 +0000
Message-ID: <31223.rc148921687@nixpkgs.nixlore.dev>
In-Reply-To: <31223.rc148921487@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev> <31223.rc148921487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#discussion_r148921687
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -345,11 +352,32 @@ in {
> [...]
> -          database = "/var/lib/matrix-synapse/homeserver.db";
> -        };
> +          sqlite3 = { database = "${cfg.state_path}/homeserver.db"; };
> +          psycopg2 = {
> +            user = cfg.database_user;
> +            database = cfg.database_name;
> +          };
> +        }."${cfg.database_type}";

It didn't even occur to me you could do this. I'm no Nix language expert, so no strong feelings.
