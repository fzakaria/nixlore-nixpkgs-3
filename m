From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 20:52:16 +0000
Message-ID: <48602.c430785538@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430785538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=0d8864f2-e6f9-4869-8ed2-bdd083719c5c)

Attempted: pkgsCross.mingwW64.nix

Partial log (click to expand)
```
src/linenoise/linenoise.cpp:944:12: warning: 'atexit_registered' defined but not used [-Wunused-variable]
 static int atexit_registered = 0; /* register atexit just 1 time */
            ^~~~~~~~~~~~~~~~~
src/linenoise/linenoise.cpp:943:12: warning: 'rawmode' defined but not used [-Wunused-variable]
 static int rawmode = 0; /* for atexit() function to check if restore is needed*/
            ^~~~~~~
make: *** [mk/patterns.mk:3: src/nix/build.o] Error 1
make: *** [mk/patterns.mk:3: src/nix/cat.o] Error 1
builder for '/nix/store/cj6n4zb5wkb554dvzjkdffjyxqw911nz-nix-2.1.3-x86_64-pc-mingw32.drv' failed with exit code 2
error: build of '/nix/store/cj6n4zb5wkb554dvzjkdffjyxqw911nz-nix-2.1.3-x86_64-pc-mingw32.drv' failed
```
