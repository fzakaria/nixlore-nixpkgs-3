From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blastem: init at 0.5.1
Date: Fri, 31 Aug 2018 04:14:28 +0000
Message-ID: <44956.c417547444@nixpkgs.nixlore.dev>
In-Reply-To: <44956@nixpkgs.nixlore.dev>
References: <44956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44956#issuecomment-417547444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44956&attempt_id=d619b336-ba49-48e0-be6c-ab11048b3315)

Attempted: blastem

Partial log (click to expand)
```
gcc -o blastem blastem.o system.o genesis.o debug.o gdb_remote.o vdp.o render_sdl.o ppm.o io.o romdb.o hash.o menu.o xband.o realtec.o i2c.o nor.o sega_mapper.o multi_game.o serialize.o terminal.o config.o tern.o util.o gst.o 68kinst.o m68k_core.o m68k_core_x86.o gen.o backend.o mem.o arena.o gen_x86.o backend_x86.o ym2612.o psg.o wave.o sms.o z80inst.o z80_to_x86.o -O2 -flto -lm -L/nix/store/2bqr2gs50csfn8p6z45a50lrji0nm7q9-SDL2-2.0.8/lib -L/nix/store/s82b9b9mm7lhx2sr3w9rcd6r1yxl5ncl-libglvnd-1.0.0/lib -L/nix/store/53apw743zpvq0pyf5laq98n76vghkjcz-glew-2.1.0/lib -L/nix/store/vh0vfimr2ayjrygz88zy2wyg8wb9c2m1-glu-9.0.0/lib -Wl,-rpath,/nix/store/2bqr2gs50csfn8p6z45a50lrji0nm7q9-SDL2-2.0.8/lib -Wl,--enable-new-dtags -lSDL2 -lGLEW -lGLU -lGL -m64
true ./blastem
gcc -O2 -flto -I/nix/store/xrl7qdizi75q7cc7wzz8nbncz8733z00-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/ch9625za0imx3dliphqna395779l46w9-mesa-noglu-18.1.5-dev/include -I/nix/store/x6zj2xpkj7wlijjajrxx9nqcp3f66hm1-glew-2.1.0-dev/include -I/nix/store/n0jg162x004jfffbai20m3pm2rwljlyq-glu-9.0.0-dev/include -std=gnu99 -Wreturn-type -Werror=return-type -Werror=implicit-function-declaration -Wno-unused-value  -DX86_64 -m64  -O2 -flto -lm -L/nix/store/2bqr2gs50csfn8p6z45a50lrji0nm7q9-SDL2-2.0.8/lib -L/nix/store/s82b9b9mm7lhx2sr3w9rcd6r1yxl5ncl-libglvnd-1.0.0/lib -L/nix/store/53apw743zpvq0pyf5laq98n76vghkjcz-glew-2.1.0/lib -L/nix/store/vh0vfimr2ayjrygz88zy2wyg8wb9c2m1-glu-9.0.0/lib -Wl,-rpath,/nix/store/2bqr2gs50csfn8p6z45a50lrji0nm7q9-SDL2-2.0.8/lib -Wl,--enable-new-dtags -lSDL2 -lGLEW -lGLU -lGL -m64  termhelper.c   -o termhelper
/bin/sh: /bin/echo: not found
xcf2png font_interlace_variable.xcf > font_interlace_variable.png
./img2tiles.py -s font_interlace_variable.spec font_interlace_variable.tiles
make: ./img2tiles.py: Command not found
make: *** [Makefile:236: font_interlace_variable.tiles] Error 127
builder for '/nix/store/ackpz07frgy7a0277fw5pdm80zcz72y2-blastem-0.5.1.drv' failed with exit code 2
error: build of '/nix/store/ackpz07frgy7a0277fw5pdm80zcz72y2-blastem-0.5.1.drv' failed
```
