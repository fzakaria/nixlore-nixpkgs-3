From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Redo: add doc to ghc wrapper
Date: Fri, 07 Feb 2020 19:26:49 +0000
Message-ID: <77523.rc376565972@nixpkgs.nixlore.dev>
In-Reply-To: <77523.rc368105541@nixpkgs.nixlore.dev>
References: <77523@nixpkgs.nixlore.dev> <77523.rc368105541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77523#discussion_r376565972
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -57,6 +57,8 @@ symlinkJoin {
>    # as a dedicated drv attribute, like `compiler-name`
>    name = ghc.name + "-with-packages";
>    paths = paths ++ [ghc];
> +  extraOutputsToInstall = ["doc"];
> +  allowCollisions = true;

I am not sure how to remedy that issue. My problem with the "simple solution" is this: If different versions of a package exist, then these versions differ in the set of dependencies they link or flags they've been compiled with or something like that. Arguably, those differences may very well manifest in the API and in the generated documentation, so I would assume that those `foobar.haddock` files might differ, too. Ignoring collisions means that we'll just pick a random one and link it into the generated store path. But that doesn't feel right. The `foobar.haddock` file you'll get should be bundled in some obvious way with the library that it belongs to. This means that `doc` hierarchy might need `$out` baked into its directory name, maybe? Then there would be no more file collisions, because the `*.haddock` files would no longer be ambiguous. Does that make sense?
