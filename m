From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.makeOverridable: Propagate function arguments
Date: Wed, 02 Oct 2019 21:00:19 +0000
Message-ID: <67809.rc330768896@nixpkgs.nixlore.dev>
In-Reply-To: <67809.rc330591670@nixpkgs.nixlore.dev>
References: <67809@nixpkgs.nixlore.dev> <67809.rc330591670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67809#discussion_r330768896
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -277,10 +277,17 @@ rec {
> [...]
> +        __functor = self: f;
> +        __functionArgs = args;
> +      }
> +    # Don't wrap with another functor attrset if it's already one
> +    else if builtins.isAttrs f && f ? __functor then
> +      f // {
> +        __functionArgs = args;
> +      }

Ah yeah you actually got something there. The case of a doubly-wrapped functor can never occur in `makeOverridable`!

The only potential candidates are the `setFunctionArgs` in `copyArgs`, which is only ever called with a newly constructed function (no functor possible), or in the `lib.isFunction result` case, but because `isAttrs` is true for functors too, it would have been caught in the previous condition already, therefore `result` can't be a functor either.
