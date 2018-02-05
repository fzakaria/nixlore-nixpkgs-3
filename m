From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] assaultcube: init at official master branch , rev = "9f537b0876a39d7686e773040469fbb1417de18b"
Date: Mon, 05 Feb 2018 14:40:46 +0000
Message-ID: <34623.c363103645@nixpkgs.nixlore.dev>
In-Reply-To: <34623@nixpkgs.nixlore.dev>
References: <34623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34623#issuecomment-363103645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34623&attempt_id=e24dd1bb-a0a9-4193-95bb-d18113c8ee62)

Partial log (click to expand)
```
clang++ -O3 -fomit-frame-pointer -Wall -fsigned-char -DSTANDALONE -I. -Ibot -I../enet/include -c -o stream-standalone.o stream.cpp
clang++ -O3 -fomit-frame-pointer -Wall -fsigned-char -DSTANDALONE -I. -Ibot -I../enet/include -c -o tools-standalone.o tools.cpp
tools.cpp:800:14: fatal error: 'SDL_timer.h' file not found
    #include "SDL_timer.h"
             ^~~~~~~~~~~~~
1 error generated.
make: *** [Makefile:172: tools-standalone.o] Error 1
make: Leaving directory '/private/tmp/nix-build-assaultcube-01052017.drv-0/source/source/src'
builder for '/nix/store/yxqkdfbinqfcmqpd2prvpbv7qi6ffv3d-assaultcube-01052017.drv' failed with exit code 2
error: build of '/nix/store/yxqkdfbinqfcmqpd2prvpbv7qi6ffv3d-assaultcube-01052017.drv' failed
```
