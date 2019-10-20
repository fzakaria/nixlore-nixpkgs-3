From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkl: 2019.3 -> 2019.5
Date: Sun, 20 Oct 2019 23:48:15 +0000
Message-ID: <71476.rc336805563@nixpkgs.nixlore.dev>
In-Reply-To: <71476.patch.5671f6e00ac6@nixpkgs.nixlore.dev>
References: <71476@nixpkgs.nixlore.dev> <71476.patch.5671f6e00ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71476#discussion_r336805563
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -82,12 +90,12 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -      install_name_tool -change @rpath/libtbb.dylib $out/lib/libtbb.dylib $out/lib/libmkl_tbb_thread.dylib
> -      install_name_tool -change @rpath/libtbbmalloc.dylib $out/lib/libtbbmalloc.dylib $out/lib/libtbbmalloc_proxy.dylib
> +    for f in $out/lib/*.dylib; do
> +      install_name_tool -id $out/lib/$(basename $f) $f || true
> +    done
> +    install_name_tool -change @rpath/libiomp5.dylib $out/lib/libiomp5.dylib $out/lib/libmkl_intel_thread.dylib
> +    install_name_tool -change @rpath/libtbb.dylib $out/lib/libtbb.dylib $out/lib/libmkl_tbb_thread.dylib
> +    install_name_tool -change @rpath/libtbbmalloc.dylib $out/lib/libtbbmalloc.dylib $out/lib/libtbbmalloc_proxy.dylib

Just consistently indenting this.
