From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iasl: 20180313 -> 20180508, temporary fix for upstream issue #387
Date: Wed, 16 May 2018 19:31:00 +0000
Message-ID: <40608.c389638482@nixpkgs.nixlore.dev>
In-Reply-To: <40608@nixpkgs.nixlore.dev>
References: <40608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40608#issuecomment-389638482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40608&attempt_id=982fcda3-c6e1-4a97-9af4-16e288ef4df3)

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
builder for '/nix/store/nf9sj9ffks41fm0m9223jykvcddqbfxd-iasl-20180508.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/nf9sj9ffks41fm0m9223jykvcddqbfxd-iasl-20180508.drv' failed
```
