From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Mon, 31 Oct 2016 17:00:48 +0000
Message-ID: <18380.rc85783824@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85783824
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -245,23 +287,46 @@ rec {
> [...]
> +            t2  = elemAt functor.wrapped 1;
> +            t1' = head   f'.wrapped;
> +            t2' = elemAt f'.wrapped 1;
> +            mt1 = t1.typeMerge t1'.functor;
> +            mt2 = t2.typeMerge t2'.functor;
> +        in
> +           # Eithers wrapping different types are unmergeable
> +           if (t1.name != t1'.name) || (t2.name != t2'.name)

Testing the name in the `either` type should no longer be necessary iff this is being handler by the `defaultTypeMerge` function.  In which case, only `mt1 == null || mt2 == null` would be necessary.
