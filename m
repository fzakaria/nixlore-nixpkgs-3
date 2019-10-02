From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.makeOverridable: Propagate function arguments
Date: Wed, 02 Oct 2019 15:04:05 +0000
Message-ID: <67809.rc330603835@nixpkgs.nixlore.dev>
In-Reply-To: <67809.rc330591670@nixpkgs.nixlore.dev>
References: <67809@nixpkgs.nixlore.dev> <67809.rc330591670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67809#discussion_r330603835
X-GitHub-Login: Profpatsch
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

Ah, let’s add it to the documentation then.

But then the question is actually why we might run into a situation where we call set multiple times in the first place (in the calling code).
