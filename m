From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phonon-backend-vlc: use qt5 by default
Date: Tue, 26 Jun 2018 16:25:55 +0000
Message-ID: <42586.c400376280@nixpkgs.nixlore.dev>
In-Reply-To: <42586@nixpkgs.nixlore.dev>
References: <42586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42586#issuecomment-400376280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42586&attempt_id=6b55f409-ddee-44b1-aed9-6aac09cf9912)

Attempted: libsForQt5.phonon-backend-vlc, minitube

Partial log (click to expand)
```
c++ -c -Iinclude -I../UsageEnvironment/include -I../groupsock/include -m64  -fPIC -I. -O2 -DSOCKLEN_T=socklen_t -D_LARGEFILE_SOURCE=1 -D_FILE_OFFSET_BITS=64 -Wall -DBSD=1 Media.cpp
g++: error: unrecognized command line option '-m64'
make[1]: *** [Makefile:32: Media.o] Error 1
make[1]: Leaving directory '/build/live/liveMedia'
make: *** [Makefile:33: all] Error 2
builder for '/nix/store/fhs150gvirinppx9h31y9cb5md92b1vz-live555-2018.02.28.drv' failed with exit code 2
cannot build derivation '/nix/store/r2x9vpbk9xkvsjhx1n02ggnm04215qv4-vlc-3.0.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mlzjr7rnsjdsgpcgiagwvn0hhgslgw18-phonon-backend-vlc-qt5-0.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/krph681cwzh7vcanywn5zk05ai8qf0gb-minitube-2.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/krph681cwzh7vcanywn5zk05ai8qf0gb-minitube-2.9.drv', '/nix/store/mlzjr7rnsjdsgpcgiagwvn0hhgslgw18-phonon-backend-vlc-qt5-0.10.1.drv' failed
```
