From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmw: 0.43 -> 0.44
Date: Wed, 13 Mar 2019 16:46:21 +0000
Message-ID: <57493.rc265226389@nixpkgs.nixlore.dev>
In-Reply-To: <57493.rc264860030@nixpkgs.nixlore.dev>
References: <57493@nixpkgs.nixlore.dev> <57493.rc264860030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57493#discussion_r265226389
X-GitHub-Login: veprbl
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

When doing a complete switch to qt5 is would be good to take https://nixos.org/nixpkgs/manual/#ssec-qt-applications into account
