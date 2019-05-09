From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: add a callStack2nix function
Date: Thu, 09 May 2019 11:35:16 +0000
Message-ID: <61067.rc282447134@nixpkgs.nixlore.dev>
In-Reply-To: <61067.rc282406062@nixpkgs.nixlore.dev>
References: <61067@nixpkgs.nixlore.dev> <61067.rc282406062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61067#discussion_r282447134
X-GitHub-Login: cdepillabout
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

I didn't look at this super deeply, but I think what happens is the following:

1. `stack2nix` calls into the `stack` codebase to do a bunch of stuff.  Part of this process involves `stack` downloading all of the `extra-deps` defined in the `stack.yaml`.  `extra-deps` can be packages that are up on Hackage.  They can also be Haskell packages that are specified as URLs, git repos, etc.  These packages are downloaded to the `.stack-work/downloaded/` directory.
2. `stack2nix` then calls into the `cabal2nix` codebase to actually create nix derivations for each Haskell package defined in the stackage LTS, as well as all the packages defined in `extra-deps`.
3. For `extra-deps` that can be fetched from Hackage, I think `cabal2nix` just downloads the .cabal file for the package from Hackage and runs on that.  For packages that can't be fetched from Hackage (for instance, Haskell packages that are only available on Github), `cabal2nix` downloads the repo using tools like `nix-prefetch-git`, and then runs on the .cabal file contained in the repo.  However, using prefetchers like `nix-prefetch-git` doesn't work when running under `nix-build`.

----------------------------------------------------------------------------------------------------

Ideally, I'd like to get this PR merged in, since it does still work in many instances (specifically, for any stack project that doesn't contain Git repos as `extra-deps`).

After that, I'd like to send a PR to the `stack2nix` repo fixing it up so that it doesn't cause `cabal2nix` to try to call tools like `nix-prefetch-git`.  I think that this can be done by calling `cabal2nix` on the copy of the repo downloaded to `.stack-work/downloaded/`, instead of passing the URL of the repo to `cabal2nix` as done currently.
