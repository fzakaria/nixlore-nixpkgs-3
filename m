From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Thu, 02 Aug 2018 01:39:41 +0000
Message-ID: <44308.rc207080122@nixpkgs.nixlore.dev>
In-Reply-To: <44308.rc206974350@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev> <44308.rc206974350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#discussion_r207080122
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lzip/default.nix b/pkgs/tools/compression/lzip/default.nix
> @@ -4,14 +4,15 @@ stdenv.mkDerivation rec {
> [...]
>    src = fetchurl {
>      url = "mirror://savannah/lzip/${name}.tar.gz";
>      sha256 = "0319q59kb8g324wnj7xzbr7vvlx5bcs13lr34j0zb3kqlyjq2fy9";
>    };
>  
> -  configureFlags = "CPPFLAGS=-DNDEBUG CFLAGS=-O3 CXXFLAGS=-O3" + stdenv.lib.optionalString stdenv.isCross " CXX=${stdenv.cc.targetPrefix}c++";
> +  configureFlags = "CPPFLAGS=-DNDEBUG CFLAGS=-O3 CXXFLAGS=-O3"
> +                 + stdenv.lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) " CXX=${stdenv.cc.targetPrefix}c++";

@dezgeg but that's why we do https://github.com/NixOS/nixpkgs/issues/21471! :) namely the prefixing compilers always to level the playing field.
