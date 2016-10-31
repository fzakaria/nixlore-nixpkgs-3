From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Mon, 31 Oct 2016 17:14:56 +0000
Message-ID: <18380.rc85786633@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85786633
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -245,23 +287,46 @@ rec {
> [...]
> +    either = t1: t2: mkOptionType rec {
> +      name = "either";
> +      description = "${t1.description} or ${t2.description}";
>        check = x: t1.check x || t2.check x;
>        merge = mergeOneOption;
> +      typeMerge = f':
> +        let t1  = head   functor.wrapped;
> +            t2  = elemAt functor.wrapped 1;

Why should these be re-computed, as we already know them as `t1` and `t2` from the `either` function arguments?
