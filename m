From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Fri, 15 Mar 2019 11:48:09 +0000
Message-ID: <56720.rc265948885@nixpkgs.nixlore.dev>
In-Reply-To: <56720.patch.44a798e36f06@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev> <56720.patch.44a798e36f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#discussion_r265948885
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -105,6 +105,52 @@ in
> [...]
> +        example = [
> +          "nextcloud"
> +          "matomo"
> +        ];
> +      };
> +
> +      ensureUsers = mkOption {
> +        default = [];

Mhm, as @danbst mentioned, this should be `types.submodule`.
