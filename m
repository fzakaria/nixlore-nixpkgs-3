From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Geany: 1.30 -> 1.30.1
Date: Sun, 19 Mar 2017 18:14:44 +0000
Message-ID: <24067.rc106813999@nixpkgs.nixlore.dev>
In-Reply-To: <24067.rc106813851@nixpkgs.nixlore.dev>
References: <24067@nixpkgs.nixlore.dev> <24067.rc106813851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24067#discussion_r106813999
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/geany/default.nix b/pkgs/applications/editors/geany/default.nix
> @@ -13,8 +15,9 @@ stdenv.mkDerivation rec {
>    };
>  
>    NIX_LDFLAGS = if stdenv.isDarwin then "-lintl" else null;
> -
> -  buildInputs = [ gtk2 which pkgconfig intltool file ];
> +  
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ gtk2 which intltool file ];

@Mic92 was thinking it may be, will fix it :) running nox-review right now before I merge
