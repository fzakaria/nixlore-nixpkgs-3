From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp-with-plugins: Fix build errors with exiv2-0.27.1
Date: Sat, 06 Jul 2019 00:57:31 +0000
Message-ID: <64353.rc300815069@nixpkgs.nixlore.dev>
In-Reply-To: <64353.patch.cc49c9694728@nixpkgs.nixlore.dev>
References: <64353@nixpkgs.nixlore.dev> <64353.patch.cc49c9694728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64353#discussion_r300815069
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ufraw/default.nix b/pkgs/applications/graphics/ufraw/default.nix
> @@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
>      gtk2 gtkimageview bzip2 zlib
>      libjpeg libtiff cfitsio exiv2 lcms2 lensfun
>    ] ++ stdenv.lib.optional withGimpPlugin gimp;
> +  patches = [

Can you add a comment that these are needed for exiv2 0.27.1?
Would it also be okay to combine these patches?
