From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.makeOverridable: Propagate function arguments
Date: Thu, 11 Oct 2018 08:31:21 +0000
Message-ID: <47535.rc224359373@nixpkgs.nixlore.dev>
In-Reply-To: <47535.rc223209776@nixpkgs.nixlore.dev>
References: <47535@nixpkgs.nixlore.dev> <47535.rc223209776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47535#discussion_r224359373
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -68,16 +68,17 @@ rec {
>      let
>        ff = f origArgs;
>        overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs origArgs else newArgs);
> +      override = lib.setFunctionArgs (newArgs: makeOverridable f (overrideWith newArgs)) (lib.functionArgs f);

> While I do agree this patch makes sense for `override`, it seems to me that this would not work as when using `override` after an `overrideDerivation` call. The reason being that `makeOverridable` would not be able to infer the list of arguments from the (args: ...) function.

I think that's alright, `overrideDerivation` is meant to be lower-level and [`override` is recommended](https://nixos.org/nixpkgs/manual/#sec-pkg-overrideDerivation) in almost all cases.

> Instead I will suggest to either add a new `makeOverridable` or change the current one to accept an extra `expectedArgs` input, which would be bound to `functionArgs f` by the caller.

This almost entirely nullifies the benefits of this change, because you won't be able to query the function arguments for any `.override`, but only the ones that got explicitly enabled for it, which won't happen on a large scale.

I'll see what it takes to fix the evaluation errors
