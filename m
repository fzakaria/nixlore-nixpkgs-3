From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.makeOverridable: Propagate function arguments
Date: Sat, 10 Nov 2018 11:39:52 +0000
Message-ID: <47535.rc232449997@nixpkgs.nixlore.dev>
In-Reply-To: <47535.rc223209776@nixpkgs.nixlore.dev>
References: <47535@nixpkgs.nixlore.dev> <47535.rc223209776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47535#discussion_r232449997
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -68,16 +68,17 @@ rec {
>      let
>        ff = f origArgs;
>        overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs origArgs else newArgs);
> +      override = lib.setFunctionArgs (newArgs: makeOverridable f (overrideWith newArgs)) (lib.functionArgs f);

I do not consider `overrideDerivation` / `overrideAttrs` to be any lower level than `override`. Both are dealing with making changes at different stages of the evaluation.

Having an argument to recall what are the argument should not make any difference. Why do you think it would make a difference?
