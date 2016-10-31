From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Mon, 31 Oct 2016 16:50:59 +0000
Message-ID: <18380.rc85781741@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85781741
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -17,10 +17,25 @@ rec {
>    };
>  
>  
> +  # Default type merging function
> +  # takes two type functors and return the merged type
> +  defaultTypeMerge = f: f':
> +    if f.wrapped != null
> +       then f.type (f.wrapped.typeMerge f'.wrapped.functor)

We should also guard that `f'.wrapped` is not `null` and return `null`.  Otherwise this function would fail with an error message which would mention that we expected `wrapped` to be an attribute set, while we got `null`, which is not as helpful as the error message related to the fact that we cannot merge both types.

Do the same for the `payload` attribute below.
