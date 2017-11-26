From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OCRmyPDF: v.5.4.3
Date: Sun, 26 Nov 2017 03:12:08 +0000
Message-ID: <32053.rc153058940@nixpkgs.nixlore.dev>
In-Reply-To: <32053.patch.3eb20855a546@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev> <32053.patch.3eb20855a546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053#discussion_r153058940
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    pillow
> +    pdfrw
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://gitlab.mister-muffin.de/josch/img2pdf;
> +    description = "Losslessly convert raster images to PDF. ";
> +    license = lib.licenses.lgpl3;

Since you are using `with stdenv.lib;` lib is already scoped and this could be shortened to `license = licenses.lgpl3;`.
