From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TBS: fix modules
Date: Mon, 01 Oct 2018 21:58:33 +0000
Message-ID: <47596.c426078017@nixpkgs.nixlore.dev>
In-Reply-To: <47596@nixpkgs.nixlore.dev>
References: <47596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47596#issuecomment-426078017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47596&attempt_id=58f44b12-c403-4da7-a50c-2587da8eac4e)

Attempted: linuxPackages.tbs

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages_latest.tbs

Partial log (click to expand)
```
make[5]: *** [/nix/store/384gzgiypyg8hbb1klbk8j25hxby9gf8-linux-4.14.73-dev/lib/modules/4.14.73/source/scripts/Makefile.build:329: /build/media_build/v4l/hfi.o] Error 1
make[4]: *** [/nix/store/384gzgiypyg8hbb1klbk8j25hxby9gf8-linux-4.14.73-dev/lib/modules/4.14.73/source/Makefile:1527: _module_/build/media_build/v4l] Error 2
make[3]: *** [Makefile:146: sub-make] Error 2
make[2]: *** [Makefile:24: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/384gzgiypyg8hbb1klbk8j25hxby9gf8-linux-4.14.73-dev/lib/modules/4.14.73/build'
make[1]: *** [Makefile:53: default] Error 2
make[1]: Leaving directory '/build/media_build/v4l'
make: *** [Makefile:26: all] Error 2
builder for '/nix/store/namgcqqg7nhcfmy11a5svcv9lgcwl7jv-tbs-2018.04.18-4.14.73.drv' failed with exit code 2
error: build of '/nix/store/namgcqqg7nhcfmy11a5svcv9lgcwl7jv-tbs-2018.04.18-4.14.73.drv' failed
```
