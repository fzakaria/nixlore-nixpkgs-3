From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Wed, 12 Feb 2020 00:18:03 +0000
Message-ID: <79877.rc377976424@nixpkgs.nixlore.dev>
In-Reply-To: <79877.patch.71120e0e9df2@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev> <79877.patch.71120e0e9df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#discussion_r377976424
X-GitHub-Login: roberth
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

This looks like it won't work for invocations that only become valid *after* overriding. I hope I'm wrong.
Also this is demanding `missingArgs` on all `callPackage` invocations. What's the performance impact?
