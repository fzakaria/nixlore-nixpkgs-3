From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable OCR for ccextractor
Date: Fri, 15 Jan 2021 00:18:12 +0000
Message-ID: <76534.rc557782746@nixpkgs.nixlore.dev>
In-Reply-To: <76534.rc555247675@nixpkgs.nixlore.dev>
References: <76534@nixpkgs.nixlore.dev> <76534.rc555247675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76534#discussion_r557782746
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ccextractor/default.nix b/pkgs/applications/video/ccextractor/default.nix
> @@ -17,7 +20,11 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ pkgconfig cmake ];
>  
> -  buildInputs = [ glew glfw3 leptonica tesseract3 zlib ] ++ stdenv.lib.optional (!stdenv.isLinux) libiconv;
> +  cmakeFlags = [
> +    "-DWITH_OCR=${if ocrSupport then "ON" else "OFF"}"
> +  ];
> +
> +  buildInputs = [ glew glfw3 leptonica tesseract4 zlib ] ++ stdenv.lib.optional (!stdenv.isLinux) libiconv;

Please use lib instead of stdenv.lib.
