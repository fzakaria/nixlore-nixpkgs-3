From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Wed, 31 May 2017 22:31:35 +0000
Message-ID: <26287.rc119490357@nixpkgs.nixlore.dev>
In-Reply-To: <26287.rc119477382@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev> <26287.rc119477382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#discussion_r119490357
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

Ah, thanks for the reference!

I'm unsure how to do it the other way (avoid using functions). Without them every added package would need to be effectively doubled, e.g. we'd need to have two lists of identical packages but for different architectures specified by users (we in fact have this now as `hardware.opengl.extraPackages{,32}` and it looks quite ugly). Also I think a function is just a very natural way to express this idea (abstract away from arch, and focus on "what packages are needed").

Any ideas much appreciated!
