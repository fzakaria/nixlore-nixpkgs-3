From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell infra: Fix cross compilation to work with new system
Date: Sun, 02 Jul 2017 12:49:26 +0000
Message-ID: <26799.rc125182587@nixpkgs.nixlore.dev>
In-Reply-To: <26799.patch.bf687907d749@nixpkgs.nixlore.dev>
References: <26799@nixpkgs.nixlore.dev> <26799.patch.bf687907d749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26799#discussion_r125182587
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -39,33 +63,114 @@ in stdenv.mkDerivation (rec {
>  
>    postPatch = "patchShebangs .";
>  
> -  preConfigure = commonPreConfigure;
> +  #v p dyn
> +  preConfigure = stdenv.lib.optionalString (targetPlatform != hostPlatform)''
> +    sed 's|#BuildFlavour  = quick-cross|BuildFlavour  = perf-cross|' mk/build.mk.sample > mk/build.mk

Idem
