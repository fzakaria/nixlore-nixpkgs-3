From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Wed, 27 Dec 2017 10:27:45 +0000
Message-ID: <33057.rc158794126@nixpkgs.nixlore.dev>
In-Reply-To: <33057.patch.41df99400149@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev> <33057.patch.41df99400149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#discussion_r158794126
X-GitHub-Login: nbp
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

follow-up: I think exposing the `condition` here might be helpful in the future as a way to filter out bad packages from the input lists, such as preventing X libraries to be used.

Note, In the case of `check-meta.nix`, this `assert condition;` statement is only used to enforce the strictness of the condition, as it will throw before the assertion can catch it. There is no proper `false` value returned, unless the `config.handleEvalIssue` function is set to return it.
