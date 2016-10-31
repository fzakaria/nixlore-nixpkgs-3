From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Mon, 31 Oct 2016 17:06:29 +0000
Message-ID: <18380.rc85784912@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85784912
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -245,23 +287,46 @@ rec {
> [...]
> -        name = "one of ${concatMapStringsSep ", " show values}";
> +      mkOptionType rec {
> +        name = "enum";
> +        description = "one of ${concatMapStringsSep ", " show values}";
>          check = flip elem values;
>          merge = mergeOneOption;
> +        typeMerge = defaultTypeMerge functor;
> +        functor = { type = enum; wrapped = null; payload = values; binOp = a: b: a ++ b; };

nit: Should we avoid duplicates in the enumerated values?
