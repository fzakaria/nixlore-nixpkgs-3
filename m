From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: fix build compiling with ghc 8.4.4
Date: Sat, 23 Feb 2019 12:13:50 +0000
Message-ID: <56162.rc259577251@nixpkgs.nixlore.dev>
In-Reply-To: <56162.rc259575380@nixpkgs.nixlore.dev>
References: <56162@nixpkgs.nixlore.dev> <56162.rc259575380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56162#discussion_r259577251
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -49,13 +49,13 @@ in {
>  
>      ghc822 = callPackage ../development/compilers/ghc/8.2.2.nix {
>        bootPkgs = packages.ghc822Binary;
> -      inherit (buildPackages.python3Packages) sphinx;
> +      sphinx = buildPackages.python3Packages.sphinx_1_7_9;

I just assumed the sphinx breakage was only fixed in >= ghc8.6.
