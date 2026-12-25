From: "gbr-ufs" <gbr-ufs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] any2nix-{api, website}: init
Date: Fri, 25 Dec 2026 20:43:50 +0000
Message-ID: <607358.rc5057053064@nixpkgs.nixlore.dev>
In-Reply-To: <607358.rc5057017288@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev> <607358.rc5057017288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358#discussion_r5057053064
X-GitHub-Login: gbr-ufs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225204350.Ifx4Rk5iIEenjk1x2PAEpARV5Py7omkJWk62iqWOhe4@z>

> diff --git a/nixos/modules/services/misc/any2nix-api.nix b/nixos/modules/services/misc/any2nix-api.nix
> @@ -0,0 +1,90 @@
> [...]
> +      description = ''
> +        The IP address on which any2nix-api listens.
> +      '';
> +    };
> +
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 3000;

These are not really meant to be used together because you can enable the `api` feature for the  `any2nix-website` crate to get an `/api` endpoint (which is actually `any2nix-api` underneath). That's mentioned [on the README](https://tangled.org/gs-101.dev/any2nix/tree/main/any2nix-website#crate-features), but maybe I should clarify this somewhere in here.
