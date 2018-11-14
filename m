From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtools: 4.0.19 -> 4.0.20
Date: Wed, 14 Nov 2018 14:52:10 +0000
Message-ID: <50351.c438688546@nixpkgs.nixlore.dev>
In-Reply-To: <50351@nixpkgs.nixlore.dev>
References: <50351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50351#issuecomment-438688546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50351&attempt_id=46625886-e76c-437d-af7a-6ff7683bcb1c)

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
builder for '/nix/store/2q0qafy8bq6npdvln0b1k885lcwaniyw-mtools-4.0.20.drv' failed with exit code 2
error: build of '/nix/store/2q0qafy8bq6npdvln0b1k885lcwaniyw-mtools-4.0.20.drv' failed
```
