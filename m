From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Wed, 27 Dec 2017 11:30:04 +0000
Message-ID: <33057.rc158800774@nixpkgs.nixlore.dev>
In-Reply-To: <33057.rc158794126@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev> <33057.rc158794126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#discussion_r158800774
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -142,13 +142,22 @@ rec {
> [...]
>          };
>  
>        outputsList = map outputToAttrListElement outputs;
> -  in commonAttrs // { outputUnspecified = true; };
> +    in commonAttrs // {
> +      outputUnspecified = true;
> +      drvPath = assert condition; drv.drvPath;
> +      outPath = assert condition; drv.outPath;

> `check-meta.nix` will throw before the assertion can catch it

`check-meta.nix` is being changed in this PR to return a boolean.
