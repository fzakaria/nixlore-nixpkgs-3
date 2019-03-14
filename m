From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmw: 0.43 -> 0.44
Date: Thu, 14 Mar 2019 14:55:49 +0000
Message-ID: <57493.rc265610235@nixpkgs.nixlore.dev>
In-Reply-To: <57493.rc264860030@nixpkgs.nixlore.dev>
References: <57493@nixpkgs.nixlore.dev> <57493.rc264860030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57493#discussion_r265610235
X-GitHub-Login: marius851000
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

I have finally force the use of Qt5 (as tes3mp use qt5), but made it in a separate commit, so it can be easily canceled.
