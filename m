From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: init at unstable-2019-07-28
Date: Thu, 01 Aug 2019 12:27:05 +0000
Message-ID: <65567.rc309669718@nixpkgs.nixlore.dev>
In-Reply-To: <65567.rc308519469@nixpkgs.nixlore.dev>
References: <65567@nixpkgs.nixlore.dev> <65567.rc308519469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65567#discussion_r309669718
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://github.com/diasurgical/devilutionX.git";
> +    inherit rev;
> +    sha256 = "0s812km118qq5pzlzvzfndvag0mp6yzvm69ykc97frdiq608zw4f";
> +  };
> +
> +  NIX_CFLAGS_COMPILE = "-I${SDL2_ttf}/include/SDL2";

Confirmed `SDL2_ttf` is not being included at all using `cmakeFlags = [ "-DCMAKE_VERBOSE_MAKEFILE=ON" ];`:

`/nix/store/hpzj855nkgjvg58nrhq4910sb9q3kss1-gcc-wrapper-7.4.0/bin/g++  -DASIO_STANDALONE -DDEVILUTION_STUB -DFASTER -D_DEBUG -I/build/source/SourceX -I/build/source/3rdParty/asio/include -I/build/source/3rdParty/Radon/Radon/include -I/build/source/3rdParty/libsmacker -I/build/source/Source -I/build/source/SourceS -isystem /nix/store/nrhxlhmrnrvzsj43jia7b75gh5yc6gpg-SDL2-2.0.9-dev/include/SDL2 -isystem /nix/store/gyaz86rz0rxznvphs36cjl86ms4bzqw5-SDL2_mixer-2.0.4/include/SDL2  -O3 -DNDEBUG   -Wall -Wextra -Wno-write-strings -Wno-multichar -Wno-unused-parameter -fsigned-char -fsanitize=address -fsanitize-recover=address -Wno-unknown-pragmas -pthread -std=c++14 -o CMakeFiles/devilutionx.dir/SourceX/miniwin/dsound.cpp.o -c /build/source/SourceX/miniwin/dsound.cpp`
