From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: 20180320 -> 20180803
Date: Wed, 08 Aug 2018 04:53:52 +0000
Message-ID: <44659.c411284775@nixpkgs.nixlore.dev>
In-Reply-To: <44659@nixpkgs.nixlore.dev>
References: <44659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44659#issuecomment-411284775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44659&attempt_id=5ba8eda4-3aec-482a-b990-e162cf85a4bd)

Attempted: x42-plugins

Partial log (click to expand)
```
  -o build/balance.so balance.c \
  -shared -Wl,-Bstatic -Wl,-Bdynamic  -lm
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
g++: error: unrecognized command line option '-mfpmath=sse'
make[1]: *** [Makefile:192: build/balance.so] Error 1
make[1]: Leaving directory '/build/x42-plugins-20180803/balance.lv2'
make: *** [Makefile:34: balance.lv2] Error 2
builder for '/nix/store/871pf9rb7fc65gl2y2k2qzd1h6gjvfqp-x42-plugins-20180803.drv' failed with exit code 2
error: build of '/nix/store/871pf9rb7fc65gl2y2k2qzd1h6gjvfqp-x42-plugins-20180803.drv' failed
```
