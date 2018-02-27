From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ii: 1.7 -> 1.8
Date: Tue, 27 Feb 2018 03:24:20 +0000
Message-ID: <35719.c368734681@nixpkgs.nixlore.dev>
In-Reply-To: <35719@nixpkgs.nixlore.dev>
References: <35719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35719#issuecomment-368734681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35719&attempt_id=13c0d50f-652c-4e38-85b9-d8d793d746cd)

Partial log (click to expand)
```
strlcpy.c:11:1: error: definition of builtin function '__builtin___strlcpy_chk'
strlcpy(char *dst, const char *src, size_t siz)
^
/nix/store/lvbg3qxa84bck05k425mj5n4hxx2n60n-Libsystem-osx-10.11.6/include/secure/_string.h:105:3: note: expanded from macro 'strlcpy'
  __builtin___strlcpy_chk (dest, src, len, __darwin_obsz (dest))
  ^
1 warning and 4 errors generated.
make: *** [Makefile:19: strlcpy.o] Error 1
builder for '/nix/store/pydgg4g1jsvd67mlxxiwc1wrry2v8xxr-ii-1.8.drv' failed with exit code 2
error: build of '/nix/store/pydgg4g1jsvd67mlxxiwc1wrry2v8xxr-ii-1.8.drv' failed
```
