From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Thu, 20 Feb 2020 02:26:03 +0000
Message-ID: <80447.rc381679063@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc381637434@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc381637434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r381679063
X-GitHub-Login: grahamc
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

I know `ensurexxx` has been here longer than this PR, and I don't like it any better :P. ensureUsers in particular is Very scary for me. If initialScript could work, I think that would be okay-ish. initialScript is less bad, since it has in its name the fact that it is almost guaranteed to be lies and doesn't attempt to pretend that it is declarative.
