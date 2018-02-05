From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Mon, 05 Feb 2018 01:45:41 +0000
Message-ID: <31223.rc165868192@nixpkgs.nixlore.dev>
In-Reply-To: <31223.rc148921487@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev> <31223.rc148921487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#discussion_r165868192
X-GitHub-Login: 7c6f434c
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

Well, an alternative is to have two different options for two databases, I guess. Maybe defining with `mkIf`, so that you cannot set the wrong one.

I am not sure that would be better.
