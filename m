From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: 20180812 -> 20181103
Date: Wed, 28 Nov 2018 14:41:59 +0000
Message-ID: <51130.c442470285@nixpkgs.nixlore.dev>
In-Reply-To: <51130@nixpkgs.nixlore.dev>
References: <51130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51130#issuecomment-442470285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51130&attempt_id=aff629d7-ac31-4489-b5b4-781eab268fc1)

Attempted: x42-plugins

Partial log (click to expand)
```
  -o build/balance.so balance.c \
  -shared -Wl,-Bstatic -Wl,-Bdynamic  -lm
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
g++: error: unrecognized command line option '-mfpmath=sse'
make[1]: *** [Makefile:192: build/balance.so] Error 1
make[1]: Leaving directory '/build/x42-plugins-20181103/balance.lv2'
make: *** [Makefile:34: balance.lv2] Error 2
builder for '/nix/store/0xs62sqdfinkkgyfp4wdxs1p0vphag2n-x42-plugins-20181103.drv' failed with exit code 2
error: build of '/nix/store/0xs62sqdfinkkgyfp4wdxs1p0vphag2n-x42-plugins-20181103.drv' failed
```
