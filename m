From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmw: 0.43 -> 0.44
Date: Wed, 13 Mar 2019 12:51:34 +0000
Message-ID: <57493.rc265110112@nixpkgs.nixlore.dev>
In-Reply-To: <57493.rc264860030@nixpkgs.nixlore.dev>
References: <57493@nixpkgs.nixlore.dev> <57493.rc264860030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57493#discussion_r265110112
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -11,20 +12,24 @@ let
> [...]
>    };
>  
>    enableParallelBuilding = true;
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ cmake boost ffmpeg qt4 bullet mygui openscenegraph_ SDL2 unshield openal libXt ];
> +  buildInputs = [ cmake boost ffmpeg bullet mygui openscenegraph_ SDL2 unshield openal libXt ]
> +  ++ [ (if useQt5 then qt5.qtbase else qt4) ];

Based on that thread, single threading isn't actually an issue and there seems to be consensus upstream to get off qt4 when possible. Furthermore, the distros I checked that carry openmw (debian, gentoo, opensuse, arch) are all building against qt5 and the closer we can be to the packaging on other distros, the easier troubleshooting will be.
