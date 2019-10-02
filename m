From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.makeOverridable: Propagate function arguments
Date: Wed, 02 Oct 2019 21:02:00 +0000
Message-ID: <67809.rc330769534@nixpkgs.nixlore.dev>
In-Reply-To: <67809.rc330591670@nixpkgs.nixlore.dev>
References: <67809@nixpkgs.nixlore.dev> <67809.rc330591670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67809#discussion_r330769534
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

So it really doesn't matter for this PR, I'll get rid of the `setFunctionArgs` double-wrap-prevention commit. It's just added complexity without any use
