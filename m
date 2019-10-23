From: "j0sh" <j0sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srt: Fix wrong `srt.pc` include path
Date: Wed, 23 Oct 2019 07:03:40 +0000
Message-ID: <71669.c545300731@nixpkgs.nixlore.dev>
In-Reply-To: <71669@nixpkgs.nixlore.dev>
References: <71669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71669#issuecomment-545300731
X-GitHub-Login: j0sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! Can confirm with a quick test [1] that this fix works.

[1] Overriding the cmakeFlags attribute to insert the new flag:
```nix
let
  nixpkgs = import <nixpkgs> {};
  srt = nixpkgs.srt.overrideAttrs (oldAttrs: rec {  cmakeFlags = nixpkgs.srt.cmakeFlags ++ [ "-DCMAKE_INSTALL_INCLUDEDIR=include" ]; }) ;
in
  with nixpkgs;
  stdenv.mkDerivation rec {
    name = "SRT_Fixed";
    env = buildEnv  { name = name; paths = buildInputs; };
    buildInputs = [ pkg-config srt ];
  }
```
Results in:
```
$ pkg-config --cflags --libs srt
-I/nix/store/82dkq0hb40ifgqm0kdg2mwkbpnsgjmip-srt-1.3.2/include -I/nix/store/82dkq0hb40ifgqm0kdg2mwkbpnsgjmip-srt-1.3.2/include/srt -L/nix/store/82dkq0hb40ifgqm0kdg2mwkbpnsgjmip-srt-1.3.2/lib -lsrt
```
