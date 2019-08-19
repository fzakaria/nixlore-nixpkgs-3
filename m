From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btanks: patching away wrong lua library
Date: Mon, 19 Aug 2019 11:14:38 +0000
Message-ID: <66852.rc315157477@nixpkgs.nixlore.dev>
In-Reply-To: <66852.rc315154357@nixpkgs.nixlore.dev>
References: <66852@nixpkgs.nixlore.dev> <66852.rc315154357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66852#discussion_r315157477
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/btanks/default.nix b/pkgs/games/btanks/default.nix
> @@ -14,19 +15,24 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://salsa.debian.org/games-team/btanks/raw/master/debian/patches/pow10f.patch";
>        sha256 = "1h45790v2dpdbccfn6lwfgl8782q54i14cz9gpipkaghcka4y0g9";
>      })
>    ];
>  
>    meta = with stdenv.lib; {
> -    homepage = https://sourceforge.net/projects/btanks/;
> +    homepage = "https://sourceforge.net/projects/btanks/";

https://github.com/NixOS/rfcs/pull/45
