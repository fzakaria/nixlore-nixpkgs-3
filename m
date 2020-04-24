From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack: fix darwin library identifiers
Date: Fri, 24 Apr 2020 18:54:39 +0000
Message-ID: <85952.rc414793700@nixpkgs.nixlore.dev>
In-Reply-To: <85952.rc414792572@nixpkgs.nixlore.dev>
References: <85952@nixpkgs.nixlore.dev> <85952.rc414792572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85952#discussion_r414793700
X-GitHub-Login: LnL7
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

No library identifiers should the absolute path to the dylib, with this the linker wil try to find `$PWD/liblapack.dylib` which obviously won't exsist in the numpy build, etc.
