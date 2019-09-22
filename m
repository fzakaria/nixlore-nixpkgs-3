From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.makeOverridable: Propagate function arguments
Date: Sun, 22 Sep 2019 03:39:47 +0000
Message-ID: <67809.rc326881792@nixpkgs.nixlore.dev>
In-Reply-To: <67809.rc326875293@nixpkgs.nixlore.dev>
References: <67809@nixpkgs.nixlore.dev> <67809.rc326875293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67809#discussion_r326881792
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -66,28 +66,31 @@ rec {
> [...]
> -        # Transform ff into a functor while propagating its arguments
> -        lib.setFunctionArgs ff (lib.functionArgs ff) // {
> +      if builtins.isAttrs result then
> +        result // {
> +          override = overrideArgs;
> +          overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
> +          ${if result ? overrideAttrs then "overrideAttrs" else null} = fdrv:
> +            overrideResult (x: x.overrideAttrs fdrv);

The attribute has been throwing an error already forever, so removing it is already the next step
