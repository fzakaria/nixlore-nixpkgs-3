From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Wed, 31 May 2017 21:37:31 +0000
Message-ID: <26287.rc119480459@nixpkgs.nixlore.dev>
In-Reply-To: <26287.rc119477382@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev> <26287.rc119477382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#discussion_r119480459
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -367,22 +367,47 @@ rec {
> [...]
>          functor = (defaultFunctor name) // { wrapped = finalType; };
>        };
>  
> +    # Function from `from` to `to`.
> +    function = from: to:
> +      assert from.getSubModules == null;
> +      mkOptionType rec {
> +        name = "function";

Please elaborate :3
