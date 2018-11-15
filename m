From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Thu, 15 Nov 2018 12:16:38 +0000
Message-ID: <50382.rc233819714@nixpkgs.nixlore.dev>
In-Reply-To: <50382.rc233814120@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev> <50382.rc233814120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#discussion_r233819714
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spruned.nix b/nixos/modules/services/networking/spruned.nix
> @@ -0,0 +1,60 @@
> [...]
> +        type = types.enum [ "mainnet" "testnet" ];
> +        default = "mainnet";
> +        description = ''
> +          Whether to use Bitcoin mainnet or testnet.
> +        '';
> +      };
> +      extraArguments = mkOption {
> +        type = types.string;

Or even better: `types.listOf types.str`, then you can properly escape arguments with `lib.escapeShellArgs`, but it does require using lists instead: `extraArguments = [ "--mempoolsize" "20" "--debug" ]`
