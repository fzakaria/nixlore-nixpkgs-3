From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: add a callStack2nix function
Date: Mon, 13 May 2019 05:17:59 +0000
Message-ID: <61067.rc283189899@nixpkgs.nixlore.dev>
In-Reply-To: <61067.rc282406062@nixpkgs.nixlore.dev>
References: <61067@nixpkgs.nixlore.dev> <61067.rc282406062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61067#discussion_r283189899
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -315,6 +315,245 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> +    #
> +    # For instance, with the PureScript example above, callStack2nix is
> +    # convenient to use if you're working on a frontend project written in
> +    # PureScript, and you need the PureScript compiler available in your
> +    # environment.  However, callStack2nix should not be used if you want to
> +    # hack on the PureScript compiler itself.
> +    #
> +    # TODO: Currently this doesn't work for stack.yaml files that have extra-deps

> I don't know if this change would be accepted to those prefetchers, since putting stuff into /nix/store is basically why they exist.

Maybe we could have "hash generators" that prefetchers would use, but I'm not entirely sure that it's worth the effort than just adding something like `--no-store-add` toggle to existing prefetchers.

> I think we need to determine whether we value having this (somewhat?) useful function in nixpkgs

Maybe with revised documentation that clearly states the limitations (I had to ask a question why this TODO means), it would add value while documenting where it won't work. Bonus would be actually parsing `extra-deps` and check if it uses anything else than cabal package and fail with a good error. But then energy is better spent just getting fetchers to be more generic :)
