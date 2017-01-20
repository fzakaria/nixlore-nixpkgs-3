From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Fri, 20 Jan 2017 00:00:42 +0000
Message-ID: <21875.rc96987469@nixpkgs.nixlore.dev>
In-Reply-To: <21875.patch.5cbcd3af69d8@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev> <21875.patch.5cbcd3af69d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#discussion_r96987469
X-GitHub-Login: nbp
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

This would not work if multiple options are declared with the same type.
Also, merging multiple `coerceTo` types or even a `coerceTo` with a `finalType` might not be easy, add a failing test case and a nicer error message.
