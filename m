From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling OpenSSL 1.1 is broken on most platforms
Date: Sun, 25 Apr 2021 15:59:24 +0000
Message-ID: <82924.c826347153@nixpkgs.nixlore.dev>
In-Reply-To: <82924@nixpkgs.nixlore.dev>
References: <82924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82924#issuecomment-826347153
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status for Windows MinGW (if anyone cares :stuck_out_tongue:):
- openssl 1.1 doesn't cross-compile, but I think this is expected
  see https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L16898-L16901
  ```
  openssl =
    if stdenv.hostPlatform.isMinGW # Work around broken cross build
    then openssl_1_0_2
    else openssl_1_1;
  ```
  also see https://github.com/NixOS/nixpkgs/pull/108170, where that's getting fixed
  Also https://github.com/NixOS/nixpkgs/pull/108170 is trying to fix that
- openssl 1.0.2 cross-compiles if it's overriden with `withPerl = false;`. Currently perl does not cross-compile to windows.

Should `withPerl` get some default value besides "true"? Like, maybe `stdenv.buildPlatform == stdenv.hostPlatform`? That seemed to be causing issues on other platforms as well.
