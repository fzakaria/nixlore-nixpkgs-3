From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Changes needed by Reflex Platform
Date: Mon, 27 Feb 2017 04:49:46 +0000
Message-ID: <23199.rc103136245@nixpkgs.nixlore.dev>
In-Reply-To: <23199.rc103096327@nixpkgs.nixlore.dev>
References: <23199@nixpkgs.nixlore.dev> <23199.rc103096327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199#discussion_r103136245
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghcjs/base.nix b/pkgs/development/compilers/ghcjs/base.nix
> @@ -159,6 +163,7 @@ in mkDerivation (rec {
>          --with-cabal ${cabal-install}/bin/cabal \
>          --with-gmp-includes ${gmp.dev}/include \
>          --with-gmp-libraries ${gmp.out}/lib
> +      ${if isNull ghcLibdir then "" else ''echo "${ghcLibdir}" > "$out/lib/ghcjs-${version}/ghc_libdir"''}

@cstrahan, @ryantrinkle briefly explained to me that GHCJS has a "hack" that checks for the presence of this symlink and will use it as a way of adding GHCJS plugins. @ryantrinkle uses a plugin in reflex platform that is designed to add more performance optimizations. It is minimally effective at this point but he plans to expand it extensively.

However, for any sort of real accuracy or precision, we would need to hear directly from @ryantrinkle or @luite.
