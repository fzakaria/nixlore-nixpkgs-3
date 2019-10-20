From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive: 2018 -> 2019, poppler: 0.74.0 -> 0.81.0
Date: Sun, 20 Oct 2019 18:16:38 +0000
Message-ID: <71419.rc336790028@nixpkgs.nixlore.dev>
In-Reply-To: <71419.rc336789247@nixpkgs.nixlore.dev>
References: <71419@nixpkgs.nixlore.dev> <71419.rc336789247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71419#discussion_r336790028
X-GitHub-Login: veprbl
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

@jtojnar I thought it was exactly the opposite: there can be future new files that will need to be patched. Can you provide an example of script shebang that need to remain unpatched?
