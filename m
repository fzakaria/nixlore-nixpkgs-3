From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Mon, 16 Jul 2018 18:54:43 +0000
Message-ID: <43559.rc202786810@nixpkgs.nixlore.dev>
In-Reply-To: <43559.patch.a7f208fc124f@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev> <43559.patch.a7f208fc124f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#discussion_r202786810
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -294,14 +294,14 @@ stdenv.mkDerivation ({
> [...]
>    + (optionalString (stdenv.isDarwin && (enableSharedLibraries || enableSharedExecutables)) ''
>      # Work around a limit in the macOS Sierra linker on the number of paths
>      # referenced by any one dynamic library:
>      #
>      # Create a local directory with symlinks of the *.dylib (macOS shared
>      # libraries) from all the dependencies.
> -    local dynamicLinksDir="$out/lib/links"
> +    local dynamicLinksDir="$out/lib-links"

Ẁhy?
