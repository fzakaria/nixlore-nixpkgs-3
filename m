From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Sat, 18 Aug 2018 12:26:08 +0000
Message-ID: <45013.rc211074761@nixpkgs.nixlore.dev>
In-Reply-To: <45013.rc211069287@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev> <45013.rc211069287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#discussion_r211074761
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20507,7 +20512,12 @@ with pkgs;
> [...]
>  
> -  blas = callPackage ../development/libraries/science/math/blas { };
> +  # We use linkName to pass a different name to --with-blas-libs for
> +  # fflas-ffpack and linbox, because we use blas on darwin but openblas
> +  # elsewhere.
> +  # See see https://github.com/NixOS/nixpkgs/pull/45013.
> +  blas = (callPackage ../development/libraries/science/math/blas { })
> +    .overrideAttrs(oldAttrs: { passthru.linkName = "blas"; });

So you can directly add this to `pkgs/development/libraries/sciene/math/{open,}blas/default.nix`.
