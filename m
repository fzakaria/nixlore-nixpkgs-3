From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zam-plugins: 3.9 -> 3.10
Date: Tue, 20 Feb 2018 15:49:56 +0000
Message-ID: <35130.c367021193@nixpkgs.nixlore.dev>
In-Reply-To: <35130@nixpkgs.nixlore.dev>
References: <35130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35130#issuecomment-367021193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35130&attempt_id=03f925da-fee3-444d-ad4b-d578740f5f50)

Partial log (click to expand)
```
make -C dpf/dgl
make[1]: Entering directory '/build/zam-plugins-a3321af/dpf/dgl'
g++ src/Application.cpp -Wall -Wextra -pipe -MD -MP -fPIC -DPIC -DNDEBUG -O2 -mtune=generic -msse -msse2 -fdata-sections -ffunction-sections -fvisibility=hidden -std=c++11 -fvisibility-inlines-hidden  -I/nix/store/lgm1f0dimaahis6qj20268nwmw2k4c69-libX11-1.6.5-dev/include -I/nix/store/pmwxgl3kygqqnkgjcwskccblxdmp51ba-xproto-7.0.31/include -I/nix/store/accmn5xnllazkjh19anskzjxdih6cx1f-kbproto-1.0.7/include -I/nix/store/3q9ilnrg8fibwmvmxr2zf416hki3q3rh-mesa-noglu-17.3.3-dev/include -I. -Isrc -Wno-type-limits -fpermissive -c -o src/Application.cpp.o
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
make[1]: *** [Makefile:66: src/Application.cpp.o] Error 1
make[1]: Leaving directory '/build/zam-plugins-a3321af/dpf/dgl'
make: *** [Makefile:18: libs] Error 2
builder for '/nix/store/362ch7a5mnfrzyvy747gzsx91k4l2ph4-zam-plugins-3.10.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/362ch7a5mnfrzyvy747gzsx91k4l2ph4-zam-plugins-3.10.drv' failed
```
