From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Thu, 19 Jan 2017 23:47:20 +0000
Message-ID: <21875.rc96985745@nixpkgs.nixlore.dev>
In-Reply-To: <21875.patch.5cbcd3af69d8@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev> <21875.patch.5cbcd3af69d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#discussion_r96985745
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -352,6 +352,25 @@ rec {
>        functor = (defaultFunctor name) // { wrapped = [ t1 t2 ]; };
>      };
>  
> +    coercedTo = coercedType: coerceFunc: finalType: assert coercedType.getSubModules == null; mkOptionType rec {

nit: move the `assert` and `mkOptionType` on new lines.
