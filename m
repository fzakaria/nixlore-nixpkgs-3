From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell builder: don't copy packages from GHCs
Date: Sat, 16 Mar 2019 12:45:17 +0000
Message-ID: <57706.rc266200151@nixpkgs.nixlore.dev>
In-Reply-To: <57706.patch.e20093d76a14@nixpkgs.nixlore.dev>
References: <57706@nixpkgs.nixlore.dev> <57706.patch.e20093d76a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57706#discussion_r266200151
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -212,7 +212,14 @@ let
> [...]
> +    # If this dependency has a package database, then copy the contents of it, unless
> +    # it is one of our GHCs. These can appear in our dependencies when we are doing
> +    # native builds, and they have  package databases in them, but we do not want to 
> +    # copy them over. 
> +    # We don't need to, since those packages will be provided by the GHC when we compile 
> +    # with it, and doing so can result in having multiple copies of e.g. Cabal in the database 
> +    # with the same name and version, which is ambiguous.
> +    if [ -d "$p/lib/${ghcName}/package.conf.d" ] && [ "$p" != "${ghc}" ] && [ "$p" != "${nativeGhc}" ]; then

Have you actually tested this change?
