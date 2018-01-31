From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4 package overrides
Date: Wed, 31 Jan 2018 10:10:23 +0000
Message-ID: <34404.rc165005808@nixpkgs.nixlore.dev>
In-Reply-To: <34404.patch.ae1e9fbf870c@nixpkgs.nixlore.dev>
References: <34404@nixpkgs.nixlore.dev> <34404.patch.ae1e9fbf870c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34404#discussion_r165005808
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -41,4 +41,1041 @@ self: super: {
> [...]
> +
> +  free = overrideCabal super.free (drv: {
> +    ## Upstreamed, awaiting a Hackage release
> +    ##
> +    ##     • Could not deduce (Semigroup (IterT m a))
> +    ##         arising from the superclasses of an instance declaration
> +    ##       from the context: (Monad m, Monoid a)
> +    src = pkgs.fetchgit {

Would it be possible to use `fetchGitHub` instead of `fetchgit`? It's a minor optimization, granted, but `fetchGitHub` downloads a single tarball rather than fetching each file individually and is therefore more efficient.
