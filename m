From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darktable: Fix compilation on macOS
Date: Tue, 14 Aug 2018 21:19:54 +0000
Message-ID: <44922.c413019920@nixpkgs.nixlore.dev>
In-Reply-To: <44922@nixpkgs.nixlore.dev>
References: <44922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44922#issuecomment-413019920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44922&attempt_id=d75b2771-fac5-4566-9548-441ad52f57e8)

Attempted: darktable

Partial log (click to expand)
```
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/modifier.cpp.o] Error 1
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/auxfun.cpp.o] Error 1
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/lens.cpp.o] Error 1
make[1]: *** [libs/lensfun/CMakeFiles/lensfun.dir/all] Error 2
make: *** [all] Error 2
builder for '/nix/store/iq8lg87zfn0gxg5kbivx32j8kqh0g5bb-lensfun-0.3.2.drv' failed with exit code 2
cannot build derivation '/nix/store/nv3ypcpgn1hxv5kbnv1a6d376fvma1c5-darktable-2.4.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nv3ypcpgn1hxv5kbnv1a6d376fvma1c5-darktable-2.4.4.drv' failed
```
