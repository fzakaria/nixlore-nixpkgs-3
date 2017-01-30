From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Mon, 30 Jan 2017 16:57:53 +0000
Message-ID: <21875.rc98486825@nixpkgs.nixlore.dev>
In-Reply-To: <21875.rc96987469@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev> <21875.rc96987469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#discussion_r98486825
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -352,6 +352,25 @@ rec {
> [...]
> +                                  coerced = coerceFunc val;
> +                                in assert finalType.check coerced; coerced;
> +
> +        in finalType.merge loc (map (def: def // { value = coerceVal def.value; }) defs);
> +      getSubOptions = finalType.getSubOptions;
> +      getSubModules = finalType.getSubModules;
> +      substSubModules = m: coercedTo coercedType coerceFunc (finalType.substSubModules m);
> +      functor = (defaultFunctor name) // { wrapped = finalType; };

Sorry, I don't fully understand how `functor` and `typeMerge` work and what are their purpose -- how are types merged in the module system and where does this occur? I don't want to blindly fix things by example :D
