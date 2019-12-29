From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sun, 29 Dec 2019 22:09:03 +0000
Message-ID: <75798.rc361875050@nixpkgs.nixlore.dev>
In-Reply-To: <75798.rc361862353@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.rc361862353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361875050
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/woff2/default.nix b/pkgs/development/web/woff2/default.nix
> @@ -13,18 +13,25 @@ stdenv.mkDerivation rec {
> [...]
>  
>    propagatedBuildInputs = [ brotli ];
>  
> -  # without this binaries only get built if shared libs are disable
> -  patchPhase = ''
> +  postPatch = if static then ''
> +    sed 's@NAMES brolidec@NAMES brolidec_static@' -i cmake/FindBrotliDec.cmake
> +    sed 's@NAMES brolienc@NAMES brolienc_static@' -i cmake/FindBrotliEnc.cmake

This actually needs to be gone. See my proposed change below.
