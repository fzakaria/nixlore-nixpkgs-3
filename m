From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive-bin: disable mfluajit on ppc64(le)
Date: Wed, 22 Aug 2018 20:26:38 +0000
Message-ID: <45475.rc212096069@nixpkgs.nixlore.dev>
In-Reply-To: <45475.patch.8c73d2b48a77@nixpkgs.nixlore.dev>
References: <45475@nixpkgs.nixlore.dev> <45475.patch.8c73d2b48a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45475#discussion_r212096069
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -95,12 +95,13 @@ core = stdenv.mkDerivation rec {
> [...]
>      ++ [ "--without-x" ] # disable xdvik and xpdfopen
> -    ++ map (what: "--disable-${what}") [
> +    ++ map (what: "--disable-${what}") ([
>        "dvisvgm" "dvipng" # ghostscript dependency
>        "luatex" "luajittex" "mp" "pmp" "upmp" "mf" # cairo would bring in X and more
>        "xetex" "bibtexu" "bibtex8" "bibtex-x" "upmendex" # ICU isn't small
> -    ]
> +    ] ++ (if stdenv.hostPlatform.isPower && stdenv.hostPlatform.is64bit then [ "mfluajit" ] else []))

Instead of `if .. then .. else` it is better to use 
`stdenv.lib.optional (stdenv.hostPlatform.isPower && stdenv.hostPlatform.is64bit) "mfluajit"`,
which does the same thing.
