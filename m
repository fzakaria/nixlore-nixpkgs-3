From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: add a callStack2nix function
Date: Tue, 04 Jun 2019 13:16:03 +0000
Message-ID: <61067.rc290289605@nixpkgs.nixlore.dev>
In-Reply-To: <61067.rc282406062@nixpkgs.nixlore.dev>
References: <61067@nixpkgs.nixlore.dev> <61067.rc282406062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61067#discussion_r290289605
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

> Maybe we could have "hash generators" that prefetchers would use, but I'm not entirely sure that it's worth the effort than just adding something like --no-store-add toggle to existing prefetchers.

I created an issue about either having a hash generator, or adding a `--no-store-add` flag to the `nix-prefetch-url` command:

https://github.com/NixOS/nix/issues/2919

I haven't updated the documentation yet on this PR, but I will let you know when I do.
