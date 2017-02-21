From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.1.0 -> 2.2.0
Date: Tue, 21 Feb 2017 08:28:30 +0000
Message-ID: <22710.rc102152576@nixpkgs.nixlore.dev>
In-Reply-To: <22710.patch.fdd654a7a9fa@nixpkgs.nixlore.dev>
References: <22710@nixpkgs.nixlore.dev> <22710.patch.fdd654a7a9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22710#discussion_r102152576
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/libopenshot-audio.nix b/pkgs/applications/video/openshot-qt/libopenshot-audio.nix
> @@ -14,18 +14,22 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  buildInputs = [
> -    cmake doxygen
> -    libX11 libXft libXrandr libXinerama libXext libXcursor alsaLib
> -  ];
> +  buildInputs =
> +  [ pkgconfig cmake doxygen alsaLib
> +    libX11 libXft libXrandr libXinerama libXext libXcursor ];

cmake and pkgconfig should go into ```nativeBuildInputs```.
