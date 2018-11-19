From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtools: 4.0.19 -> 4.0.20
Date: Mon, 19 Nov 2018 07:43:17 +0000
Message-ID: <50681.c439799030@nixpkgs.nixlore.dev>
In-Reply-To: <50681@nixpkgs.nixlore.dev>
References: <50681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50681#issuecomment-439799030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50681&attempt_id=34f84fd5-fe54-442b-a3a5-b84821f38dde)

Attempted: mtools

Partial log (click to expand)
```
charsetConv.c:269:5: error: conflicting types for 'dos_to_wchar'
int dos_to_wchar(doscp_t *cp, char *dos, wchar_t *wchar, size_t len)
    ^
./file_name.h:34:5: note: previous declaration is here
int dos_to_wchar(doscp_t *fromDos, const char *dos, wchar_t *wchar, size_t len);
    ^
1 error generated.
make: *** [Makefile:156: charsetConv.o] Error 1
builder for '/nix/store/sd6gs1jx2hy9r19mkx6y5cf2gxfrkh7s-mtools-4.0.20.drv' failed with exit code 2
error: build of '/nix/store/sd6gs1jx2hy9r19mkx6y5cf2gxfrkh7s-mtools-4.0.20.drv' failed
```
