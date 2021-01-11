From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable OCR for ccextractor
Date: Mon, 11 Jan 2021 18:18:00 +0000
Message-ID: <76534.rc555247675@nixpkgs.nixlore.dev>
In-Reply-To: <76534.patch.65256c699b4e@nixpkgs.nixlore.dev>
References: <76534@nixpkgs.nixlore.dev> <76534.patch.65256c699b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76534#discussion_r555247675
X-GitHub-Login: SuperSandro2000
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

```suggestion
  buildInputs = [ glew glfw3 zlib ]
    ++ lib.optionals ocrSupport [ leptonica tesseract4 ]
    ++ stdenv.lib.optional (!stdenv.isLinux) libiconv;
```
