From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack: fix darwin library identifiers
Date: Fri, 24 Apr 2020 20:46:26 +0000
Message-ID: <85952.rc414853135@nixpkgs.nixlore.dev>
In-Reply-To: <85952.rc414792572@nixpkgs.nixlore.dev>
References: <85952@nixpkgs.nixlore.dev> <85952.rc414792572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85952#discussion_r414853135
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/alternatives/lapack/default.nix b/pkgs/build-support/alternatives/lapack/default.nix
> @@ -54,10 +54,6 @@ stdenv.mkDerivation {
>  '' + (if stdenv.hostPlatform.parsed.kernel.execFormat.name == "elf" then ''
>    patchelf --set-soname liblapack${canonicalExtension} $out/lib/liblapack${canonicalExtension}
>    patchelf --set-rpath "$(patchelf --print-rpath $out/lib/liblapack${canonicalExtension}):${lapackProvider}/lib" $out/lib/liblapack${canonicalExtension}
> -'' else if stdenv.hostPlatform.isDarwin then ''
> -  install_name_tool -id liblapack${canonicalExtension} \

the important thing is that in mkl it gets the ${mkl}/lib directory in the RPATH so that it can use dlopen to find the proper. Also ideally the name would be `liblapack.dylib` so that you could provide a custom value DYLD_LIBRARY_PATH, even if it was linked against openblas/mkl, but that may not work as I expected on macOS
