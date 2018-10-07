From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.makeOverridable: Propagate function arguments
Date: Sun, 07 Oct 2018 11:33:06 +0000
Message-ID: <47535.rc223209776@nixpkgs.nixlore.dev>
In-Reply-To: <47535.patch.765f8153147f@nixpkgs.nixlore.dev>
References: <47535@nixpkgs.nixlore.dev> <47535.patch.765f8153147f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47535#discussion_r223209776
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

I think this patch is changing `override` to be a functor instead of a function, in order to carry the arguments with it. 

While I do agree this patch makes sense for `override`, it seems to me that this would not work as when using `override` after an `overrideDerivation` call. The reason being that `makeOverridable` would not be able to infer the list of arguments from the (args: ...) function.

Instead I will suggest to either add a new `makeOverridable` or change the current one to accept an extra `expectedArgs` input, which would be bound to `functionArgs f` by the caller.

In addition, can you check the result of `nox review` to ensure that these changes do not break any packages as the bot seems to imply.
