From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Sun, 15 Jan 2017 19:21:19 +0000
Message-ID: <21875.rc96145427@nixpkgs.nixlore.dev>
In-Reply-To: <21875.patch.5cbcd3af69d8@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev> <21875.patch.5cbcd3af69d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#discussion_r96145427
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -352,6 +352,25 @@ rec {
>        functor = (defaultFunctor name) // { wrapped = [ t1 t2 ]; };
>      };
>  
> +    coercedTo = coercedType: coerceFunc: finalType: mkOptionType rec {
> +      name = "coercedTo";
> +      description = "${finalType.description} or ${coercedType.description} coerced to it";

These can be quite complex expressions, I am not sure that `coerce to it` would make sense in all cases.
The fact that some data are coerce is an implementation detail which does not matter from the documentation perspective of the description.  I would recommend using the same description as `types.either`.
