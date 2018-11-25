From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Sun, 25 Nov 2018 15:51:36 +0000
Message-ID: <50979.rc236078630@nixpkgs.nixlore.dev>
In-Reply-To: <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r236078630
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -93,52 +34,59 @@ in {
> [...]
> -        message = "Latitude and longitude must be provided together, and with provider set to null.";
> -      }
> -    ];
> +    assertions =
> +      with lib; let
> +        allThe = x: !(any (map isNull x));
> +        no = x: all (map isNull x);
> +        oneOf = xs: (count id xs) == 1;

These three functions are weird:
- What does `allThe` mean? Should really be `noneNull`
- What does `no` mean? It's really `allNull`
- I know what `oneOf` means, but that's not what the function does, which is `exactlyOneTrue` or so, it only accepts a list of booleans.

Best remove all these functions, they are only confusing
