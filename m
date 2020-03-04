From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Wed, 04 Mar 2020 08:59:01 +0000
Message-ID: <80447.rc387526539@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc381637434@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc381637434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r387526539
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -109,7 +109,34 @@ in
> [...]
> +          options = {
> +            name = mkOption {
> +              type = types.str;
> +              description = ''
> +                Name of the database to create.
> +              '';
> +            };
> +            lc_collate = mkOption {

Very important point about `lc_ctype` and `lc_collate` violating the current behaviour of `ensure*`, and being more similar to `initialScript`, though with database creation level instead of database software installation level granularity.
As synapse (may?) will eventually disallow databases with incorrect ctype and collation, don't we need some form of automatic ctype & collation migration anyway? That would allow to have a `lc_ctype` and `lc_collate` option that doesn't lie about the system state and behaves with the same guarantees like all other `ensure*` options.
