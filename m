From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Changes needed by Reflex Platform
Date: Sun, 26 Feb 2017 06:25:54 +0000
Message-ID: <23199.rc103096620@nixpkgs.nixlore.dev>
In-Reply-To: <23199.rc103096327@nixpkgs.nixlore.dev>
References: <23199@nixpkgs.nixlore.dev> <23199.rc103096327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199#discussion_r103096620
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghcjs/base.nix b/pkgs/development/compilers/ghcjs/base.nix
> @@ -159,6 +163,7 @@ in mkDerivation (rec {
>          --with-cabal ${cabal-install}/bin/cabal \
>          --with-gmp-includes ${gmp.dev}/include \
>          --with-gmp-libraries ${gmp.out}/lib
> +      ${if isNull ghcLibdir then "" else ''echo "${ghcLibdir}" > "$out/lib/ghcjs-${version}/ghc_libdir"''}

The [other commit](https://github.com/NixOS/nixpkgs-channels/commit/1cd07402f168329d7104e72e6cd4158f19de0b80) doesn't provide any further details, I'm afraid (just says "wip").
