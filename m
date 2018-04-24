From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfsidmap: add missing include, fix w/musl
Date: Tue, 24 Apr 2018 22:17:32 +0000
Message-ID: <39443.c384097752@nixpkgs.nixlore.dev>
In-Reply-To: <39443@nixpkgs.nixlore.dev>
References: <39443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39443#issuecomment-384097752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39443&attempt_id=4eb9c398-c29c-4bba-8fc0-d63e5106bee6)

Attempted: libnfsidmap

Partial log (click to expand)
```
cfg.c:55:9: note: '__builtin___strlcpy_chk' is a builtin with type 'unsigned long (char *, const char *, unsigned long, unsigned long)'
/nix/store/12yshvbpz9hjn7khzzf0ar67kaw6g7f7-Libsystem-osx-10.11.6/include/secure/_string.h:105:3: note: expanded from macro 'strlcpy'
  __builtin___strlcpy_chk (dest, src, len, __darwin_obsz (dest))
  ^
1 warning and 3 errors generated.
make[1]: *** [Makefile:471: cfg.lo] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libnfsidmap-0.25.drv-0/libnfsidmap-0.25'
make: *** [Makefile:308: all] Error 2
builder for '/nix/store/ybjssnqg8bwiq8h1l5cs8di3ivbmm6rs-libnfsidmap-0.25.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/ybjssnqg8bwiq8h1l5cs8di3ivbmm6rs-libnfsidmap-0.25.drv' failed
```
