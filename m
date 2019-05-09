From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: add a callStack2nix function
Date: Thu, 09 May 2019 14:56:35 +0000
Message-ID: <61067.rc282525120@nixpkgs.nixlore.dev>
In-Reply-To: <61067.rc282406062@nixpkgs.nixlore.dev>
References: <61067@nixpkgs.nixlore.dev> <61067.rc282406062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61067#discussion_r282525120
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

> I think a better way is to add support to all those prefetchers not to use nix-store --add as populating nix store isn't really needed.

I don't know if this change would be accepted to those prefetchers, since putting stuff into `/nix/store` is basically why they exist.

However, I think you're on the right track.  It might be a good idea to open up an issue against `cabal2nix` that stops it from using the prefetchers, and instead just downloads things directly with tools like `git`.  There is no reason for it to need to use the prefetchers, aside from the fact that the prefetchers make it easy to calculate the sha256 hash.  Although I don't know how easy it would be to get this change into `cabal2nix`.  It may be simpler to just work around it in `stack2nix`.

> I'm not entirely sure to merge this before that's done, as it will give a lot of failed builds and bug reports.

Yeah, I think I agree with you here.  I think we need to determine whether we value having this (somewhat?) useful function in nixpkgs, even though we know it won't work for some people, or whether we value reducing bug reports.

When working on this PR, I searched for Haskell repos online I could test it on, and I actually couldn't find even one that used non-Hackage `extra-deps` (granted, I only searched for about 5 minutes).  To me, this pushes it over the line of usefulness, so I'm slightly in favor of merging it in.

But I definitely agree that it would be ideal to have it working fully in all cases before merging it in.
