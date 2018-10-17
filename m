From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 20:07:02 +0000
Message-ID: <48602.c430769745@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430769745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=10847f68-b2e8-43b7-898e-c3d8f44b2b65)

Attempted: pkgsCross.mingwW64.nix

Partial log (click to expand)
```
     : std::aligned_storage<sizeof(_Tp), std::alignment_of<_Tp>::value>
                                  ^
/nix/store/sjpqaijd1a93zkk4ynj58zaby938rh1y-x86_64-pc-mingw32-stage-final-gcc-debug-7.3.0/x86_64-pc-mingw32/include/c++/7.3.0/ext/aligned_buffer.h:85:34: error: invalid application of 'sizeof' to incomplete type 'std::promise<nix::DownloadResult>'
make: *** [mk/patterns.mk:3: src/libstore/http-binary-cache-store.o] Error 1
make: *** [mk/patterns.mk:3: src/libstore/binary-cache-store.o] Error 1
make: *** [mk/patterns.mk:3: src/libstore/download.o] Error 1
make: *** [mk/patterns.mk:3: src/libexpr/primops/fetchMercurial.o] Error 1
make: *** [mk/patterns.mk:3: src/nix/sigs.o] Error 1
builder for '/nix/store/chgwvlc4j36h5q98azigxng51yxx71lg-nix-2.1.3-x86_64-pc-mingw32.drv' failed with exit code 2
error: build of '/nix/store/chgwvlc4j36h5q98azigxng51yxx71lg-nix-2.1.3-x86_64-pc-mingw32.drv' failed
```
