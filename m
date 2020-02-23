From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Sun, 23 Feb 2020 00:27:34 +0000
Message-ID: <80447.rc382952549@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc381637434@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc381637434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r382952549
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

@mguentner I basically agree with you (that's why I suggested to merge this and discuss the issues about `ensure*` in a separate issue), however I certainly understand @grahamc's concerns about worsening the situtation in `nixos/postgresql` and I'd like to have this resolved before having those patches in upstream.

We'll probably talk about the entire issue synchronously on IRC and try to find a suitable comproise.

Apart from this I'd probably add `matrix-synapse` at [`1.11`](https://github.com/matrix-org/synapse/releases/tag/v1.11.0) before considering this mergable again.
