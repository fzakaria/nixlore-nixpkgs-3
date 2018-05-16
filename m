From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iasl: 20180313 -> 20180508, temporary fix for upstream issue #387
Date: Wed, 16 May 2018 19:28:12 +0000
Message-ID: <40608.c389637646@nixpkgs.nixlore.dev>
In-Reply-To: <40608@nixpkgs.nixlore.dev>
References: <40608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40608#issuecomment-389637646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40608&attempt_id=2633c414-9e26-4a6f-b469-3d6dc2e4b931)

Attempted: iasl

Partial log (click to expand)
```
   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       __bos (__s), __fmt, __va_arg_pack ());
       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[1]: *** [../Makefile.rules:20: obj/aslanalyze.o] Error 1
make[1]: Leaving directory '/build/acpica-unix-20180508/generate/unix/iasl'
make: *** [generate/unix/Makefile.common:7: iasl] Error 2
builder for '/nix/store/f569i1cw3gw6qqbbc1vz1zafr4rhgggv-iasl-20180508.drv' failed with exit code 2
error: build of '/nix/store/f569i1cw3gw6qqbbc1vz1zafr4rhgggv-iasl-20180508.drv' failed
```
