From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrencode: merge with libqrencode
Date: Wed, 02 Jan 2019 01:27:53 +0000
Message-ID: <53149.rc244653841@nixpkgs.nixlore.dev>
In-Reply-To: <53149.patch.c5c2ac4f4595@nixpkgs.nixlore.dev>
References: <53149@nixpkgs.nixlore.dev> <53149.patch.c5c2ac4f4595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53149#discussion_r244653841
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -171349,12 +171349,12 @@ self: {
> [...]
>         ];
> -       libraryPkgconfigDepends = [ libqrencode ];
> +       libraryPkgconfigDepends = [ qrencode ];
>         testHaskellDepends = [ base hspec ];
>         description = "Library to generate images";
>         license = stdenv.lib.licenses.bsd3;
>         hydraPlatforms = stdenv.lib.platforms.none;
> -     }) {inherit (pkgs) libqrencode;};

I was under the impression that `pkgs/development/haskell-modules/hackage-packages.nix` shouldn't be edited by hand. This seems to me like it will break the `qr-imager` Haskell package the next time @peti runs `hackage2nix` (which happens more-or-less weekly?).

I think an issue should be created on https://github.com/NixOS/cabal2nix that aliases `libqrencode` to `qrencode`.

Here's the cabal file in question that is specifically checking for `libqrencode`:
http://hackage.haskell.org/package/qr-imager-2.0.0.2/src/qr-imager.cabal
