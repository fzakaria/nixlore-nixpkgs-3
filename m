From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Wed, 12 Feb 2020 00:25:26 +0000
Message-ID: <79877.rc377978623@nixpkgs.nixlore.dev>
In-Reply-To: <79877.rc377976424@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev> <79877.rc377976424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#discussion_r377978623
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -117,8 +117,41 @@ rec {
> [...]
> +        if lib.isFunction fn then ""
> +        else if lib.sources.pathIsDirectory fn then "in ${toString fn}/default.nix "
> +        else "in ${toString fn} ";
> +
> +      errorForArg = arg: "Function ${prettyLocation}"
> +        + "called without required argument \"${arg}\"${prettySuggestions (getSuggestions arg)}";
> +      error = lib.concatMapStringsSep "\n" errorForArg missingArgs;
> +    in if missingArgs == [] then makeOverridable f allArgs else throw error;

I guess you mean something like this:
```nix
(lib.callPackageWith {} ({ foo }: foo) {}).override { foo = 10; }
```

However this also throws an error even before this change.

Yeah the performance needs to be investigated, I think it's going to be minor though
