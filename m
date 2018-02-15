From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: make compatible with darwin
Date: Thu, 15 Feb 2018 00:09:31 +0000
Message-ID: <34973.rc168350893@nixpkgs.nixlore.dev>
In-Reply-To: <34973.patch.c0fcdb5484a3@nixpkgs.nixlore.dev>
References: <34973@nixpkgs.nixlore.dev> <34973.patch.c0fcdb5484a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34973#discussion_r168350893
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/pdf-mupdf/default.nix b/pkgs/applications/misc/zathura/pdf-mupdf/default.nix
> @@ -11,7 +12,18 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ zathura_core gtk girara openssl mupdf libjpeg jbig2dec openjpeg ];
> +
> +  buildInputs = [
> +    zathura_core gtk girara openssl mupdf libjpeg jbig2dec openjpeg
> +    gtk-mac-integration

Looks like you missed an optional
