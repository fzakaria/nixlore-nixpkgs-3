From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Sun, 25 Nov 2018 15:52:33 +0000
Message-ID: <50979.rc236078668@nixpkgs.nixlore.dev>
In-Reply-To: <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r236078668
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -93,52 +34,59 @@ in {
> [...]
> +        allThe = x: !(any (map isNull x));
> +        no = x: all (map isNull x);
> +        oneOf = xs: (count id xs) == 1;
> +        together = x: {
> +          assertion = (allThe x.items) || (no x.items);
> +          message = x.names + " must be provided together.";
> +        };
> +        coordinates = [ cfg.config.manual.lat cfg.config.manual.lon ];

If the user doesn't have `config.manual` set this throws an error, which is not good. Same with the other places where you use attributes without checking whether they exist.
