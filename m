From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Mon, 31 Oct 2016 16:47:23 +0000
Message-ID: <18380.rc85780971@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85780971
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -17,10 +17,25 @@ rec {
> [...]
> +  # Default type merging function
> +  # takes two type functors and return the merged type
> +  defaultTypeMerge = f: f':
> +    if f.wrapped != null
> +       then f.type (f.wrapped.typeMerge f'.wrapped.functor)
> +    else if f.payload != null
> +       then f.type (f.binOp f.payload f'.payload)
> +    else builtins.throw "Simple types are unmergeable.";

Shouldn't this just return `null`, as defined as part of the typeMerge property?  Also returning `null` will display the generic error message about non merge-able options.

Merging 2 identical simple type should be accepted.   `bool` and `bool` should merge fine without returning `null`.  I suggest you change the default value of `typeMerge` to `defaultTypeMerge functor`.
