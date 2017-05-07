From: "judah" <judah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: work around linker limits on Mac OS X Sierra.
Date: Sun, 07 May 2017 23:44:25 +0000
Message-ID: <25537.rc115157766@nixpkgs.nixlore.dev>
In-Reply-To: <25537.rc115101138@nixpkgs.nixlore.dev>
References: <25537@nixpkgs.nixlore.dev> <25537.rc115101138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25537#discussion_r115157766
X-GitHub-Login: judah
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

Sorry about that; sent out #25602 to remove the line.

Originally I was going to add more complicated logic to handle the different Linux/Mac cases (since the former uses a different extension for shared libraries).  But the call to `stdenv.isDarwin` has an equivalent effect.
