From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Fri, 17 Aug 2018 10:26:31 +0000
Message-ID: <45013.rc210868472@nixpkgs.nixlore.dev>
In-Reply-To: <45013.patch.8374400cecdc@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev> <45013.patch.8374400cecdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#discussion_r210868472
X-GitHub-Login: timokau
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

You can just add it directly to the openblas and blas packages. `passthru` won't cause a rebuild.
