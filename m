From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: add a callStack2nix function
Date: Thu, 09 May 2019 13:08:47 +0000
Message-ID: <61067.rc282476640@nixpkgs.nixlore.dev>
In-Reply-To: <61067.rc282406062@nixpkgs.nixlore.dev>
References: <61067@nixpkgs.nixlore.dev> <61067.rc282406062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61067#discussion_r282476640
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

I think a better way is to add support to all those prefetchers not to use `nix-store --add` as populating nix store isn't really needed.

I'm not entirely sure to merge this before that's done, as it will give a lot of failed builds and bug reports. I do see it brings value to you though, I'm a bit undecisive to be honest.
