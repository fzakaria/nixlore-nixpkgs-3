From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix cross compilation of LLVM-3.9
Date: Tue, 25 Apr 2017 20:10:42 +0000
Message-ID: <25218.rc113297651@nixpkgs.nixlore.dev>
In-Reply-To: <25218.patch.bad5ca052553@nixpkgs.nixlore.dev>
References: <25218@nixpkgs.nixlore.dev> <25218.patch.bad5ca052553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25218#discussion_r113297651
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.9/clang/default.nix b/pkgs/development/compilers/llvm/3.9/clang/default.nix
> @@ -13,7 +13,7 @@ let
>        mv clang-tools-extra-* $sourceRoot/tools/extra
>      '';
>  
> -    buildInputs = [ cmake libedit libxml2 llvm python ];
> +    buildInputs = [ buildPackages.cmake libedit libxml2 llvm python ];

`cmake` should also be a `nativeBuildInput`. Note that `buildPackages.` is not necessary in this case because `mkDerivation` will magically fish it out.
