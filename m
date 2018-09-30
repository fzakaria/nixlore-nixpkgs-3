From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipes: init at 20180930
Date: Sun, 30 Sep 2018 05:57:35 +0000
Message-ID: <47551.c425696965@nixpkgs.nixlore.dev>
In-Reply-To: <47551@nixpkgs.nixlore.dev>
References: <47551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47551#issuecomment-425696965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47551&attempt_id=430ddb60-3700-4a41-9bd2-90c1640d98c1)

Attempted: snipes

Partial log (click to expand)
```
building
build flags: -j64 -l64 SHELL=/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash
g++ -o snipes -Werror -Wall -Wextra -std=c++11 -I/nix/store/iqa762mnxq71fj2lw5j98h8xdk1palfr-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/iqa762mnxq71fj2lw5j98h8xdk1palfr-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/08c0inrfxf8l6pf7mx5aqrwnkqi6m9xy-SDL2_ttf-2.0.14/include/SDL2 -I/nix/store/iqa762mnxq71fj2lw5j98h8xdk1palfr-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/08c0inrfxf8l6pf7mx5aqrwnkqi6m9xy-SDL2_ttf-2.0.14/include/SDL2 -D_REENTRANT -O3 Snipes.cpp sdl/console.cpp sdl/keyboard.cpp sdl/sound.cpp sdl/timer.cpp -L/nix/store/pyvf271y923h7xjhymb1cpp24xzsjx16-SDL2-2.0.8/lib -Wl,-rpath,/nix/store/pyvf271y923h7xjhymb1cpp24xzsjx16-SDL2-2.0.8/lib -Wl,--enable-new-dtags -lSDL2 -lm -lSDL2_ttf
Snipes.cpp:2121:40: error: '__cdecl__' attribute directive ignored [-Werror=attributes]
 int __cdecl main(int argc, char* argv[])
                                        ^
cc1plus: all warnings being treated as errors
make: *** [GNUmakefile:10: snipes] Error 1
builder for '/nix/store/71g7hij1bjs66v9y08bm2v3ngsxyb61n-snipes-20171208.drv' failed with exit code 2
error: build of '/nix/store/71g7hij1bjs66v9y08bm2v3ngsxyb61n-snipes-20171208.drv' failed
```
