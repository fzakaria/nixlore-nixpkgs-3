From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imv: 2.1.3 -> 3.0.0
Date: Mon, 03 Sep 2018 18:19:14 +0000
Message-ID: <45976.c418172735@nixpkgs.nixlore.dev>
In-Reply-To: <45976@nixpkgs.nixlore.dev>
References: <45976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45976#issuecomment-418172735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45976&attempt_id=462a8f73-c685-4942-904b-ab4445587551)

Attempted: imv

Partial log (click to expand)
```
gcc -c -W -Wall -pedantic -Wmissing-prototypes -std=c99 -DIMV_VERSION=\""v3.0.0"\" -I/nix/store/2sdqmqgmhmkr4h2y25cs0v2a9w540y4y-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/2sdqmqgmhmkr4h2y25cs0v2a9w540y4y-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/8l9wmyxkrdpygcj2s2613ckfkg8wvbl0-SDL2_ttf-2.0.14/include/SDL2 -I/nix/store/2sdqmqgmhmkr4h2y25cs0v2a9w540y4y-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/8l9wmyxkrdpygcj2s2613ckfkg8wvbl0-SDL2_ttf-2.0.14/include/SDL2 -D_REENTRANT -D_XOPEN_SOURCE=700 -o build/list.o src/list.c
gcc -c -W -Wall -pedantic -Wmissing-prototypes -std=c99 -DIMV_VERSION=\""v3.0.0"\" -I/nix/store/2sdqmqgmhmkr4h2y25cs0v2a9w540y4y-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/2sdqmqgmhmkr4h2y25cs0v2a9w540y4y-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/8l9wmyxkrdpygcj2s2613ckfkg8wvbl0-SDL2_ttf-2.0.14/include/SDL2 -I/nix/store/2sdqmqgmhmkr4h2y25cs0v2a9w540y4y-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/8l9wmyxkrdpygcj2s2613ckfkg8wvbl0-SDL2_ttf-2.0.14/include/SDL2 -D_REENTRANT -D_XOPEN_SOURCE=700 -o build/ini.o src/ini.c
gcc -c -W -Wall -pedantic -Wmissing-prototypes -std=c99 -DIMV_VERSION=\""v3.0.0"\" -I/nix/store/2sdqmqgmhmkr4h2y25cs0v2a9w540y4y-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/2sdqmqgmhmkr4h2y25cs0v2a9w540y4y-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/8l9wmyxkrdpygcj2s2613ckfkg8wvbl0-SDL2_ttf-2.0.14/include/SDL2 -I/nix/store/2sdqmqgmhmkr4h2y25cs0v2a9w540y4y-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/8l9wmyxkrdpygcj2s2613ckfkg8wvbl0-SDL2_ttf-2.0.14/include/SDL2 -D_REENTRANT -D_XOPEN_SOURCE=700 -o build/loader.o src/loader.c
gcc -c -W -Wall -pedantic -Wmissing-prototypes -std=c99 -DIMV_VERSION=\""v3.0.0"\" -I/nix/store/2sdqmqgmhmkr4h2y25cs0v2a9w540y4y-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/2sdqmqgmhmkr4h2y25cs0v2a9w540y4y-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/8l9wmyxkrdpygcj2s2613ckfkg8wvbl0-SDL2_ttf-2.0.14/include/SDL2 -I/nix/store/2sdqmqgmhmkr4h2y25cs0v2a9w540y4y-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/8l9wmyxkrdpygcj2s2613ckfkg8wvbl0-SDL2_ttf-2.0.14/include/SDL2 -D_REENTRANT -D_XOPEN_SOURCE=700 -o build/commands.o src/commands.c
gcc -o build/imv build/bitmap.o build/navigator.o build/image.o build/imv.o build/binds.o build/util.o build/main.o build/viewport.o build/list.o build/ini.o build/loader.o build/commands.o -L/nix/store/nw93fdrg84lcmkvkj9kf03x5y3rbhn24-SDL2-2.0.8/lib -Wl,-rpath,/nix/store/nw93fdrg84lcmkvkj9kf03x5y3rbhn24-SDL2-2.0.8/lib -Wl,--enable-new-dtags -lSDL2 -lfreeimage -lSDL2_ttf -lfontconfig -lpthread
/nix/store/73y29dnrscrhsg0fzqnj1w0dbrq69flz-freeimage-3.17.0/lib/libfreeimage.so: undefined reference to `png_init_filter_functions_neon'
collect2: error: ld returned 1 exit status
make: *** [Makefile:30: build/imv] Error 1
builder for '/nix/store/lhn64j088vwlq7xpm3g9mcvvfakvkm5z-imv-3.0.0.drv' failed with exit code 2
error: build of '/nix/store/lhn64j088vwlq7xpm3g9mcvvfakvkm5z-imv-3.0.0.drv' failed
```
