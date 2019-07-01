From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdk-pixbuf: rename from gdk_pixbuf
Date: Mon, 01 Jul 2019 22:29:45 +0000
Message-ID: <61876.rc299241032@nixpkgs.nixlore.dev>
In-Reply-To: <61876@nixpkgs.nixlore.dev>
References: <61876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61876#discussion_r299241032
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -92057,7 +92057,7 @@ self: {
>       }) {inherit (pkgs) gtk3;};
>  
>    "gi-gdkpixbuf" = callPackage
> -    ({ mkDerivation, base, bytestring, Cabal, containers, gdk_pixbuf
> +    ({ mkDerivation, base, bytestring, Cabal, containers, gdk-pixbuf

You'll have to change this in `hackage2nix` here: https://github.com/NixOS/cabal2nix/blob/f4355aa45723abd15b29eb826800839278f91ed9/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs#L50

Fixing it in this file will just make it reappear the next time it's regenerated.
