From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mingw: mcfgthreads is broken
Date: Mon, 04 May 2020 23:05:08 +0000
Message-ID: <84754.c623753486@nixpkgs.nixlore.dev>
In-Reply-To: <84754@nixpkgs.nixlore.dev>
References: <84754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84754#issuecomment-623753486
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing to `x86_64-w64-mingw32` works:
```
nix-shell -p '(import <nixpkgs> { crossSystem = { config = "x86_64-w64-mingw32"; libc = "msvcrt"; }; }).hello'
```
nixpkgs now correctly errors on `x86_64-pc-mingw`, so closing this.
