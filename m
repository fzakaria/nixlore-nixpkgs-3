From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Mon, 25 Dec 2017 20:40:56 +0000
Message-ID: <33057.rc158654333@nixpkgs.nixlore.dev>
In-Reply-To: <33057.patch.41df99400149@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev> <33057.patch.41df99400149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#discussion_r158654333
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -131,8 +131,9 @@ rec {
>  
>  
>    /* Add attributes to each output of a derivation without changing
> -     the derivation itself. */
> -  addPassthru = drv: passthru:
> +     the derivation itself and then map all outputs with given
> +     functions. */
> +  extendDerivation = passthru: f: d: o: drv:

According to the name of the function, `drv` should be the first parameter.

None of the `f`, `d`, `o` use the first of the two arguments this function passes to them, so it should not pass it at all. They also simply return their second argument (what else can be done with an output path?), so it should not be passed either. The new function needs just one new argument `isValid` (or `{ isValid ? true; }`) to use as:
```
drvPath = assert isValid; drv.${outputName}.drvPath;
outPath = assert isValid; drv.${outputName}.outPath;
```
