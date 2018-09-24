From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blastem: init at 0.5.1
Date: Mon, 24 Sep 2018 18:28:44 +0000
Message-ID: <44956.c424077145@nixpkgs.nixlore.dev>
In-Reply-To: <44956@nixpkgs.nixlore.dev>
References: <44956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44956#issuecomment-424077145
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce with ` nix-build --option sandbox true -A blastem`

```
...
true ./blastem
gcc -O2 -flto -I/nix/store/cbcbqfpjkxpidsqv3r7w7slgik7fwx93-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/4x4l8q7qisjg1gabvpq99cypr646sfgb-mesa-noglu-18.1.5-dev/\
include -I/nix/store/2yabd23z60jjgw1bvbnmmjlcp58xx2nw-glew-2.1.0-dev/include -I/nix/store/bil4p8ry2haarf1yhcz5vy9m0jwxnzcs-glu-9.0.0-dev/include -std=gnu99 \
-Wreturn-type -Werror=return-type -Werror=implicit-function-declaration -Wno-unused-value  -DX86_64 -m64  -O2 -flto -lm -L/nix/store/b028c6ax8622375lp2gjc3q\
6xznpkdbr-SDL2-2.0.8/lib -L/nix/store/3v1rcfkyzrf07vhij95cy9j72qx63y5j-libglvnd-1.0.0/lib -L/nix/store/v50b6limw49rcg686akm4aidxrawmymf-glew-2.1.0/lib -L/ni\
x/store/h2ipbyqfg712x16qsagpanybpxs3249r-glu-9.0.0/lib -Wl,-rpath,/nix/store/b028c6ax8622375lp2gjc3q6xznpkdbr-SDL2-2.0.8/lib -Wl,--enable-new-dtags -lSDL2 -\
lGLEW -lGLU -lGL -m64  termhelper.c   -o termhelper
/bin/sh: /bin/echo: not found
xcf2png font_interlace_variable.xcf > font_interlace_variable.png
./img2tiles.py -s font_interlace_variable.spec font_interlace_variable.tiles
make: ./img2tiles.py: Command not found
make: *** [Makefile:236: font_interlace_variable.tiles] Error 127
builder for '/nix/store/h8cnfldwg9v8g41l565biy08ln95damh-blastem-0.5.1.drv' failed with exit code 2
error: build of '/nix/store/h8cnfldwg9v8g41l565biy08ln95damh-blastem-0.5.1.drv' failed
```
