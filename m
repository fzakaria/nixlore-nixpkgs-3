From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha24
Date: Sat, 26 Oct 2019 21:20:14 +0000
Message-ID: <43409.rc339316280@nixpkgs.nixlore.dev>
In-Reply-To: <43409.rc205986584@nixpkgs.nixlore.dev>
References: <43409@nixpkgs.nixlore.dev> <43409.rc205986584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43409#discussion_r339316280
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  buildInputs = [
> +    SDL2 SDL2_image openal libvorbis zlib curl libGL makeWrapper
> +  ] ++ stdenv.lib.optional stdenv.isDarwin boost ;
> +
> +  makeFlags = [ "OPT=true" "RELEASE=true" ];
> +
> +  CFLAGS = "-I${SDL2.dev}/include/SDL2";

```
g++ -MMD -Wall -std=c++1y -Wno-sign-compare -Wno-unused-variable -Wno-shift-count-overflow -Wno-tautological-constant-out-of-range-compare -Wno-mismatched-tags -ftemplate-depth=512 -DDATA_DIR=\"ATA_DIR\" -DRELEASE -O3 -I. -I./extern  -c animation.cpp -o obj-opt/animation.o
In file included from sdl.h:11,
                 from renderer.h:19,
                 from animation.cpp:5:
/nix/store/9rgym24jflmh4lqw0xhv752xjhwai7yj-SDL2_image-2.0.5/include/SDL2/SDL_image.h:27:10: fatal error: SDL.h: No such file or directory
 #include "SDL.h"
```
