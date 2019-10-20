From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive: 2018 -> 2019, poppler: 0.74.0 -> 0.81.0
Date: Sun, 20 Oct 2019 18:30:24 +0000
Message-ID: <71419.rc336790579@nixpkgs.nixlore.dev>
In-Reply-To: <71419.rc336789247@nixpkgs.nixlore.dev>
References: <71419@nixpkgs.nixlore.dev> <71419.rc336789247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71419#discussion_r336790579
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -271,10 +264,13 @@ dvipng = stdenv.mkDerivation {
> [...]
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ perl pkgconfig ];
>    buildInputs = [ core/*kpathsea*/ zlib libpng freetype gd ghostscript makeWrapper ];
>  
> -  preConfigure = "cd texk/dvipng";
> +  preConfigure = ''
> +    cd texk/dvipng
> +    patchShebangs .

Well, if there are new files in need of patching, the build will fail, letting us know. If we patch files that need to be patched with a host path with a build path, it will break at run time and we will not know until someone runs it.
