From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: work around linker limits on Mac OS X Sierra.
Date: Fri, 05 May 2017 22:53:10 +0000
Message-ID: <25537.rc115101138@nixpkgs.nixlore.dev>
In-Reply-To: <25537.patch.2caa7b88ae52@nixpkgs.nixlore.dev>
References: <25537@nixpkgs.nixlore.dev> <25537.patch.2caa7b88ae52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25537#discussion_r115101138
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -228,6 +228,23 @@ stdenv.mkDerivation ({
> [...]
> +    # Work around a limit in the Mac OS X Sierra linker on the number of paths
> +    # referenced by any one dynamic library:
> +    #
> +    # Create a local directory with symlinks of the *.dylib (Mac OS X shared
> +    # libraries) from all the dependencies.
> +    local dynamicLinksDir="$out/lib/links"
> +    mkdir -p $dynamicLinksDir
> +    local foundDylib=false

I don't see where `foundDylib` is used. Perhaps you wanted to set `foundDylib` to `"true"` in the `for` loop below, and then if no dylib is found, delete the (empty) `$out/lib/links` dir?
