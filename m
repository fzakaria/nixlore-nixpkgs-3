From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Sat, 07 Mar 2020 11:19:33 +0000
Message-ID: <80447.rc389247595@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc381637434@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc381637434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r389247595
X-GitHub-Login: Ma27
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

I reverted the patch that used ensure* in the matrix-synapse module, so I consider this resolved for now.

> don't we need some form of automatic ctype & collation migration anyway

IMHO no: as we've seen e.g. throughout this discussion Nix doesn't do a very good job at state management. IMHO the safest approach here would be to ask administrators to manually do the migration.

Please note that I just realized that this only affects synapse setups from the last few months as we configured databases properly before switching to ensure* here (b2d67c08d03679ba1b9a928ac5610ad940846e7f).
