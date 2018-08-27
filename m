From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Mon, 27 Aug 2018 20:23:36 +0000
Message-ID: <45682.rc213102890@nixpkgs.nixlore.dev>
In-Reply-To: <45682.patch.43110d8af50e@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev> <45682.patch.43110d8af50e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#discussion_r213102890
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -11,9 +13,15 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  buildInputs = optional stdenv.isDarwin boost
> +              ++ optional (stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64) lcms2;
>  
> -  cmakeFlags = lib.optional stdenv.isDarwin "-DOCIO_USE_BOOST_PTR=ON";
> +  cmakeFlags = optional stdenv.isDarwin "-DOCIO_USE_BOOST_PTR=ON"
> +              ++ optional (!stdenv.hostPlatform.isi686 && !stdenv.hostPlatform.isx86_64) "-DOCIO_USE_SSE=OFF"
> +              ++ optional (stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64) "-DUSE_EXTERNAL_LCMS=ON";

Probably we can switch to a non-vendored lcms on all platforms. This makes testing easier.
