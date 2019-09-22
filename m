From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.makeOverridable: Propagate function arguments
Date: Sun, 22 Sep 2019 03:39:04 +0000
Message-ID: <67809.rc326881777@nixpkgs.nixlore.dev>
In-Reply-To: <67809.rc326875240@nixpkgs.nixlore.dev>
References: <67809@nixpkgs.nixlore.dev> <67809.rc326875240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67809#discussion_r326881777
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -66,28 +66,31 @@ rec {
> [...]
> +          override = overrideArgs;
> +          overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
> +          ${if result ? overrideAttrs then "overrideAttrs" else null} = fdrv:
> +            overrideResult (x: x.overrideAttrs fdrv);
> +        }
> +      else if lib.isFunction result then
> +        # Transform the result into a functor while propagating its arguments
> +        lib.setFunctionArgs result (lib.functionArgs result) // {

It's not the same, `copyArgs` makes a function have the args of `f`, while this is `result`
