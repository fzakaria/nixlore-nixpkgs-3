From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mscgen: fix build
Date: Mon, 20 Apr 2020 04:35:23 +0000
Message-ID: <85580.rc411086814@nixpkgs.nixlore.dev>
In-Reply-To: <85580.rc411086520@nixpkgs.nixlore.dev>
References: <85580@nixpkgs.nixlore.dev> <85580.rc411086520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85580#discussion_r411086814
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mscgen/default.nix b/pkgs/tools/graphics/mscgen/default.nix
> @@ -12,7 +24,7 @@ stdenv.mkDerivation {
>      sha256 = "3c3481ae0599e1c2d30b7ed54ab45249127533ab2f20e768a0ae58d8551ddc23";
>    };
>  
> -  buildInputs = [ flex bison gd libjpeg libpng freetype zlib libwebp ];
> +  buildInputs = [ bison flex freetype gd libjpeg libpng libwebp pkg-config zlib ];

o.O :) already commented this, unfortunately its in the common discussion of this PR.
