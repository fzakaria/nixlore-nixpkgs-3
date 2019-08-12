From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: support 0750 for data directory
Date: Mon, 12 Aug 2019 06:40:48 +0000
Message-ID: <65245.rc312792231@nixpkgs.nixlore.dev>
In-Reply-To: <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
References: <65245@nixpkgs.nixlore.dev> <65245.patch.84535e0a47bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65245#discussion_r312792231
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
> @@ -69,5 +69,47 @@ let
> [...]
> +      meta = with pkgs.stdenv.lib.maintainers; {
> +        maintainers = [ danbst ];
> +      };
> +
> +      machine = { config, ...}:
> +        {
> +          services.postgresql.enable = true;
> +          services.postgresql.package = pkgs.postgresql_11;

why not to make test for all the versions with generator?
