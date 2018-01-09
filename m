From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Make GHC work on armv7l-linux
Date: Tue, 09 Jan 2018 18:57:11 +0000
Message-ID: <33405.rc160495151@nixpkgs.nixlore.dev>
In-Reply-To: <33405.patch.8ad5937f90a5@nixpkgs.nixlore.dev>
References: <33405@nixpkgs.nixlore.dev> <33405.patch.8ad5937f90a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33405#discussion_r160495151
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
> @@ -46,7 +46,7 @@ stdenv.mkDerivation (rec {
>      sed 's|#BuildFlavour  = quick-cross|BuildFlavour  = perf-cross|' mk/build.mk.sample > mk/build.mk
>    '';
>  
> -  buildInputs = [ alex autoconf automake ghc happy hscolour perl python3 sphinx ];
> +  buildInputs = [ alex autoconf automake ghc happy hscolour perl python3 sphinx ] ++ stdenv.lib.optionals (stdenv.isArm || stdenv.isAarch64) [ llvm_39 ];

`(targetPlatform.isArm || targetPlatform.isAarch64)`
