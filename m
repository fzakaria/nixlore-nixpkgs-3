From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Tue, 01 Nov 2016 15:54:30 +0000
Message-ID: <18380.rc85957868@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85957868
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -17,10 +17,43 @@ rec {
> [...]
> +  # Default type merging function
> +  # takes two type functors and return the merged type
> +  defaultTypeMerge = f: f':
> +    let wrapped = f.wrapped.typeMerge f'.wrapped.functor;
> +        payload = f.binOp f.payload f'.payload;
> +    in
> +    # cannot merge different types
> +    if (f.name != f'.name)

nit: remove useless parenthesis.
