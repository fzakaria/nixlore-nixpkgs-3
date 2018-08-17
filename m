From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Fri, 17 Aug 2018 18:55:15 +0000
Message-ID: <45013.rc211003275@nixpkgs.nixlore.dev>
In-Reply-To: <45013.rc210868472@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev> <45013.rc210868472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#discussion_r211003275
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9175,7 +9175,24 @@ with pkgs;
> [...]
>  
> -  fflas-ffpack = callPackage ../development/libraries/fflas-ffpack {};
> +  fflas-ffpack = callPackage ../development/libraries/fflas-ffpack {
> +    # We need to use blas instead of openblas on darwin,
> +    # see https://github.com/NixOS/nixpkgs/pull/45013.
> +    # We need to pass a different name to --with-blas-libs 
> +    # based on which one we use.
> +    blas = let addLinkName = { pkg, linkName }:

Ohh you're saying I should modify them to add the `passthru` attribute in `all-packages.nix`.
