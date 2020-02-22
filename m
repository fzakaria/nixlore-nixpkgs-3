From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Sat, 22 Feb 2020 19:16:28 +0000
Message-ID: <80447.rc382934631@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc381637434@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc381637434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r382934631
X-GitHub-Login: mguentner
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

The PR is more about `synapse` than `ensureDatabases`. However the later blocks the PR. How can we resolve this deadlock?
