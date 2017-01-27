From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pstoedit,plotutils: fix for darwin and mark not broken
Date: Fri, 27 Jan 2017 11:49:46 +0000
Message-ID: <22196.rc98188277@nixpkgs.nixlore.dev>
In-Reply-To: <22196.patch.a1065c782c58@nixpkgs.nixlore.dev>
References: <22196@nixpkgs.nixlore.dev> <22196.patch.a1065c782c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22196#discussion_r98188277
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pstoedit/default.nix b/pkgs/tools/graphics/pstoedit/default.nix
> @@ -13,13 +13,14 @@ stdenv.mkDerivation rec {
> [...]
> +  ]);
>  
>    meta = with stdenv.lib; {
>      description = "Translates PostScript and PDF graphics into other vector formats";
>      homepage = https://sourceforge.net/projects/pstoedit/;
>      license = licenses.gpl2;
>      maintainers = [ maintainers.marcweber ];
> -    platforms = platforms.linux;

Don't remove this line, change it to `platforms.unix`
