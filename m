From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Fri, 23 Nov 2018 20:38:12 +0000
Message-ID: <50618.rc236016245@nixpkgs.nixlore.dev>
In-Reply-To: <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r236016245
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,196 @@
> [...]
> +        example = 4000;
> +        description = "Override the default database cache size in megabytes.";
> +      };
> +      prune = mkOption {
> +        type = types.nullOr (types.coercedTo
> +          (types.enum [ "disable" "manual" ])
> +          (x: if x == "disable" then 0 else 1)
> +          types.ints.unsigned

Just use `types.nullOr (types.enum [ "disable" "manual" ])` instead and transform the values locally in this module instead.
