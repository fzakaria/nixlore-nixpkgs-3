From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmw: 0.43 -> 0.44
Date: Wed, 13 Mar 2019 07:44:27 +0000
Message-ID: <57493.rc265004075@nixpkgs.nixlore.dev>
In-Reply-To: <57493.rc264860030@nixpkgs.nixlore.dev>
References: <57493@nixpkgs.nixlore.dev> <57493.rc264860030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57493#discussion_r265004075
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

It is still the default. I have found that is because a bug with the multi threading with the render in the construction kit ( [https://github.com/OpenMW/openmw/pull/1525](https://github.com/OpenMW/openmw/pull/1525) ), and the upstream commit to updated QT5 was rejected ( at 2017, two years ago, that may be outdated ). There is also this forum discussion about it ( [https://forum.openmw.org/viewtopic.php?f=6&t=5259](https://forum.openmw.org/viewtopic.php?f=6&t=5259) ), and it appear that the issue is still not corrected. So I suppose that maybe someone will have a reason to use qt4. I have checked that the renderer on the openmw-cs world view only use one thread (25% of my 4 core computer and, with qt4, it use 32%).
