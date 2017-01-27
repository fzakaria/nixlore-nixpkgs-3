From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pstoedit,plotutils: fix for darwin and mark not broken
Date: Fri, 27 Jan 2017 11:50:22 +0000
Message-ID: <22196.rc98188339@nixpkgs.nixlore.dev>
In-Reply-To: <22196.patch.a1065c782c58@nixpkgs.nixlore.dev>
References: <22196@nixpkgs.nixlore.dev> <22196.patch.a1065c782c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22196#discussion_r98188339
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pstoedit/default.nix b/pkgs/tools/graphics/pstoedit/default.nix
> @@ -13,13 +13,14 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ zlib ghostscript imagemagick plotutils gd libjpeg libwebp ];
> +  buildInputs = [ zlib ghostscript imagemagick plotutils gd libjpeg libwebp libiconv ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [

I'd prefer having this line wrapped earlier
