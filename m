From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrencode: merge with libqrencode
Date: Wed, 02 Jan 2019 01:45:03 +0000
Message-ID: <53149.rc244654313@nixpkgs.nixlore.dev>
In-Reply-To: <53149.rc244653841@nixpkgs.nixlore.dev>
References: <53149@nixpkgs.nixlore.dev> <53149.rc244653841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53149#discussion_r244654313
X-GitHub-Login: jtojnar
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

I think that cabal2nix finds the correct package through https://github.com/peti/distribution-nixpkgs
