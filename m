From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/haskellPackages: add nativeBuildInputs to shell env
Date: Tue, 08 Aug 2017 07:05:14 +0000
Message-ID: <28033.rc131835200@nixpkgs.nixlore.dev>
In-Reply-To: <28033.patch.fe55be024081@nixpkgs.nixlore.dev>
References: <28033@nixpkgs.nixlore.dev> <28033.patch.fe55be024081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28033#discussion_r131835200
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -349,7 +349,7 @@ stdenv.mkDerivation ({
>  
>      env = stdenv.mkDerivation {
>        name = "interactive-${pname}-${version}-environment";
> -      nativeBuildInputs = [ ghcEnv systemBuildInputs ]
> +      nativeBuildInputs = [ ghcEnv systemBuildInputs nativeBuildInputs ]

I left them out on purpose because Cabal needs to know the proper search paths for those libraries to bake those into the Cabal files. Without that information, configured builds won't work outside of a nix-shell environment.
