From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Mon, 03 Jun 2019 16:04:03 +0000
Message-ID: <57947.rc289919843@nixpkgs.nixlore.dev>
In-Reply-To: <57947.rc289116462@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev> <57947.rc289116462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#discussion_r289919843
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -51,18 +58,22 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +  # explicitly and ignore the error.
> +  postFixup = stdenvNoCC.lib.optionalString stdenvNoCC.isDarwin ''
> +      for f in $out/lib/*.dylib; do
> +          install_name_tool -id $out/lib/`basename $f` $f || true
> +      done
> +      install_name_tool -change @rpath/libiomp5.dylib $out/lib/libiomp5.dylib $out/lib/libmkl_intel_thread.dylib
> +      install_name_tool -change @rpath/libtbb.dylib $out/lib/libtbb.dylib $out/lib/libmkl_tbb_thread.dylib
> +      install_name_tool -change @rpath/libtbbmalloc.dylib $out/lib/libtbbmalloc.dylib $out/lib/libtbbmalloc_proxy.dylib

If that would be a problem we would be pretty much screwed, because we use patchelf quite heavily in most derivations, including proprietary software.
