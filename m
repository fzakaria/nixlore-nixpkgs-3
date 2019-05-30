From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Thu, 30 May 2019 19:34:52 +0000
Message-ID: <57947.rc289139749@nixpkgs.nixlore.dev>
In-Reply-To: <57947.rc289116462@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev> <57947.rc289116462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#discussion_r289139749
X-GitHub-Login: smaret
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

The [ISSL](https://software.intel.com/en-us/license/intel-simplified-software-license) allows to "redistribute the software without modification".  I doubt that changing the install_name of the libraries can be considered as a modification of the software. Since we're not installing the libraries in a standard location, we can't redistribute them (at least on Darwin) if we don't change the install name accordingly.
