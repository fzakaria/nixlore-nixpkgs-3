From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add licenses
Date: Wed, 14 Nov 2018 23:38:13 +0000
Message-ID: <50371.rc233663383@nixpkgs.nixlore.dev>
In-Reply-To: <50371.patch.d458a1869f0f@nixpkgs.nixlore.dev>
References: <50371@nixpkgs.nixlore.dev> <50371.patch.d458a1869f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50371#discussion_r233663383
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/pgfplots/default.nix b/pkgs/tools/typesetting/tex/pgfplots/default.nix
> @@ -19,7 +19,8 @@ stdenv.mkDerivation {
>      cp -prd * $out/share/texmf-nix
>    ";
>  
> -  meta = {
> -    platforms = stdenv.lib.platforms.unix;
> +  meta = with stdenv.lib; {
> +    platforms = platforms.unix;
> +    license = licenses.gpl2;

I'd say `gpl3` for this one
https://sourceforge.net/p/pgfplots/code/ci/master/tree/doc/generic/pgfplots/README
