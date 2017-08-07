From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix `hoogleLocal` and `hoogle.nix` WIP
Date: Mon, 07 Aug 2017 19:30:29 +0000
Message-ID: <27991.rc131743362@nixpkgs.nixlore.dev>
In-Reply-To: <27991.patch.e9e25ec5fe77@nixpkgs.nixlore.dev>
References: <27991@nixpkgs.nixlore.dev> <27991.patch.e9e25ec5fe77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27991#discussion_r131743362
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -347,6 +351,14 @@ stdenv.mkDerivation ({
> [...]
>  
> +    # TODO: ask why the split outputs are configurable at all?
> +    # TODO: include tests for split if possible
> +    # Given the haskell package, returns
> +    # the directory containing the haddock documentation.
> +    # `null' if no haddock documentation was built.
> +    # TODO: fetch the self from the fixpoint instead
> +    haddockDir = self: if doHaddock then "${docdir self.doc}/html" else null;

I don't want this attribute to be part of every Haskell package's "API". If you want to abstract the computation of this path in some re-usable fashion, then please add an appropriate function to the `lib.nix` module and re-use it in all places that depend on that path.
