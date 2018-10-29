From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolf-shaper: init at 0.1.6
Date: Mon, 29 Oct 2018 23:44:16 +0000
Message-ID: <49087.c434120986@nixpkgs.nixlore.dev>
In-Reply-To: <49087@nixpkgs.nixlore.dev>
References: <49087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49087#issuecomment-434120986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49087&attempt_id=0eeb0deb-22bb-464b-9a78-ff7aef696230)

Attempted: wolf-shaper

Partial log (click to expand)
```
make -C dpf/dgl
make[1]: Entering directory '/build/source/dpf/dgl'
g++ src/Application.cpp -Wall -Wextra -pipe -MD -MP -fPIC -DPIC -DNDEBUG -O2 -mtune=generic -msse -msse2 -fdata-sections -ffunction-sections -fvisibility=hidden -std=c++11 -fvisibility-inlines-hidden  -I/nix/store/5bajvphlym932blmj8n6l0d5rkvp8ya3-libX11-1.6.6-dev/include -I/nix/store/wwxbr47wd66jm4h73s48fwzs5szr3sqf-xproto-7.0.31/include -I/nix/store/j6agwvfyjqjw4s108cl3yh84bzl93klj-kbproto-1.0.7/include -I/nix/store/6bfi1znjs6j5llsf42hbbr4w7va4cdcs-mesa-noglu-18.2.2-dev/include -I. -Isrc -DDGL_NAMESPACE=WOLF_SHAPER_DGL -Wno-type-limits -fpermissive -c -o src/Application.cpp.o
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
make[1]: *** [Makefile:72: src/Application.cpp.o] Error 1
make[1]: Leaving directory '/build/source/dpf/dgl'
make: *** [Makefile:36: libs] Error 2
builder for '/nix/store/ng1g2zqfg454ilfsj05d27ad6b86rlin-wolf-shaper-0.1.6.drv' failed with exit code 2
error: build of '/nix/store/ng1g2zqfg454ilfsj05d27ad6b86rlin-wolf-shaper-0.1.6.drv' failed
```
