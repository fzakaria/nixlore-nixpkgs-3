From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4 package overrides
Date: Wed, 31 Jan 2018 13:11:13 +0000
Message-ID: <34404.rc165046518@nixpkgs.nixlore.dev>
In-Reply-To: <34404.rc165005384@nixpkgs.nixlore.dev>
References: <34404@nixpkgs.nixlore.dev> <34404.rc165005384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34404#discussion_r165046518
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -41,4 +41,1041 @@ self: super: {
> [...]
> +    ## Upstreamed, awaiting a Hackage release
> +    ##
> +    ##     • Could not deduce (Semigroup (IterT m a))
> +    ##         arising from the superclasses of an instance declaration
> +    ##       from the context: (Monad m, Monoid a)
> +    src = pkgs.fetchgit {
> +      url    = "https://github.com/ekmett/free";
> +      rev    = "fcefc71ed302f2eaf60f020046bad392338b3109";

Good question! -- I've added automation to the audit script to catch the override version lagging behind upstream to the update script.  I'll update the override set tonight.

So the full answer is -- there are scripts that:
1. automatically generate set trimming proposals, and
2. audit the current override set for various invariants, like:
- Nixpkgs-supplied packages lagging behind the Hackage-based overrides 
- Upstreamed-overridden version not lagging behind upstream `master`, in terms of Cabal version number
- User-overridden version having a PR supplied and the PR _not_ being merged
- User-overridden version having the same Cabal version as upstream `master`

When I run the audit script and see any warnings, that means actions need to be taken.
