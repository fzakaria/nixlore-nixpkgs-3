From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Tue, 01 Oct 2019 13:49:56 +0000
Message-ID: <50979.rc330067859@nixpkgs.nixlore.dev>
In-Reply-To: <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r330067859
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -35,42 +46,41 @@ in {
> [...]
> -        default = 3700;
> -        description = ''
> -          Colour temperature to use at night, between
> -          <literal>1000</literal> and <literal>25000</literal> K.
> -        '';
> -      };
> +    settings = mkOption {
> +      type = with types; attrsOf (attrsOf (nullOr (oneOf [ str float bool int ])));

`toINI` doesn't seem to support floats yet. And you should either remove `nullOr` or make sure `null` results in nothing being generated.
