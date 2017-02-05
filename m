From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pstoedit,plotutils: fix for darwin and mark not broken
Date: Sun, 05 Feb 2017 20:56:16 +0000
Message-ID: <22196.rc99499478@nixpkgs.nixlore.dev>
In-Reply-To: <22196.patch.a1065c782c58@nixpkgs.nixlore.dev>
References: <22196@nixpkgs.nixlore.dev> <22196.patch.a1065c782c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22196#discussion_r99499478
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pstoedit/default.nix b/pkgs/tools/graphics/pstoedit/default.nix
> @@ -13,13 +13,16 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ zlib ghostscript imagemagick plotutils gd libjpeg libwebp ];
> +  buildInputs = [ zlib ghostscript imagemagick plotutils gd libjpeg libwebp libiconv ]

libiconv is only needed on dariwn.
