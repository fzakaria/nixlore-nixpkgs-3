From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:32:33 +0000
Message-ID: <21268.rc96103901@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96102184@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96102184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96103901
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
> @@ -70,7 +70,8 @@ let
>        };
>  
>      in
> -      import ./hackage-packages.nix { inherit pkgs stdenv callPackage; } self // {
> +      # TODO(@Ericson2314) think harder about build-time dependencies
> +      import ./hackage-packages.nix { inherit stdenv callPackage; pkgs = pkgs.buildPackages // pkgs;  } self // {

Stop-gap until cabal2nix learns buidlPackages and cross compiling. It uses gcc so needs wrappers which aren't in plain `pkgs` anymore.
