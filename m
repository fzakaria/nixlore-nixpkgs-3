From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 22:04:33 +0000
Message-ID: <48602.c430806072@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430806072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=7b628275-64db-4c07-bf6d-0e988da47a95)

Attempted: pkgsCross.mingwW64.nix

Partial log (click to expand)
```
curl-tool_writeout.o:tool_writeout.c:(.text+0x6a6): more undefined references to `__imp_curl_easy_getinfo' follow
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:838: curl.exe] Error 1
make[2]: Leaving directory '/build/curl-7.59.0/src'
make[1]: *** [Makefile:1876: all-recursive] Error 1
make[1]: Leaving directory '/build/curl-7.59.0/src'
make: *** [Makefile:925: all-recursive] Error 1
builder for '/nix/store/y20mzl99qgsqcrzrxj3xyj9chspbd072-curl-7.59.0-x86_64-pc-mingw32.drv' failed with exit code 2
cannot build derivation '/nix/store/gmragsni122wawlzn666wqn9v37rpamd-nix-2.1.3-x86_64-pc-mingw32.drv': 2 dependencies couldn't be built
error: build of '/nix/store/gmragsni122wawlzn666wqn9v37rpamd-nix-2.1.3-x86_64-pc-mingw32.drv' failed
```
