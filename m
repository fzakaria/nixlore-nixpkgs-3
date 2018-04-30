From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: 20170428 -> 20180320
Date: Mon, 30 Apr 2018 15:59:42 +0000
Message-ID: <39720.c385443966@nixpkgs.nixlore.dev>
In-Reply-To: <39720@nixpkgs.nixlore.dev>
References: <39720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39720#issuecomment-385443966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39720&attempt_id=e08cbee8-06b7-4b64-b173-23ab6eb87df5)

Attempted: x42-plugins

Partial log (click to expand)
```
  -o build/balance.so balance.c \
  -shared -Wl,-Bstatic -Wl,-Bdynamic  -lm
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
g++: error: unrecognized command line option '-mfpmath=sse'
make[1]: *** [Makefile:192: build/balance.so] Error 1
make[1]: Leaving directory '/build/x42-plugins-20180320/balance.lv2'
make: *** [Makefile:17: balance.lv2] Error 2
builder for '/nix/store/6yldzh254n3wl1wi6fa9173s21xc9rfj-x42-plugins-20180320.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/6yldzh254n3wl1wi6fa9173s21xc9rfj-x42-plugins-20180320.drv' failed
```
