From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: fix on darwin
Date: Mon, 03 Dec 2018 20:41:59 +0000
Message-ID: <51469.rc238428975@nixpkgs.nixlore.dev>
In-Reply-To: <51469.patch.73a87b57a620@nixpkgs.nixlore.dev>
References: <51469@nixpkgs.nixlore.dev> <51469.patch.73a87b57a620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51469#discussion_r238428975
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -23,7 +23,7 @@ in stdenv.mkDerivation rec {
>      freetype fontconfig lcms libpng libjpeg poppler poppler_data libtiff openexr
>      libmng librsvg libwmf zlib libzip ghostscript aalib shared-mime-info libwebp libheif
>      python pygtk libexif xorg.libXpm glib-networking libmypaint mypaint-brushes
> -  ] ++ stdenv.lib.optionals stdenv.isDarwin [ AppKit Cocoa gtk-mac-integration ]
> +  ] ++ stdenv.lib.optionals stdenv.isDarwin [ AppKit Cocoa gtk-mac-integration-gtk2 cf-private ]

Why is cf-private needed? Could you add a comment for it.
