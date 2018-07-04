From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcc: init unstable at 2018-04-05
Date: Wed, 04 Jul 2018 11:34:25 +0000
Message-ID: <43014.c402452356@nixpkgs.nixlore.dev>
In-Reply-To: <43014@nixpkgs.nixlore.dev>
References: <43014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43014#issuecomment-402452356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43014&attempt_id=3ddc6780-1600-48bd-a6ff-ddfab48aa474)

Attempted: wcc

Partial log (click to expand)
```
make[2]: Entering directory '/build/source/src/wcc'
gcc -W -Wall -Wno-discarded-qualifiers -Wno-int-conversion -Wno-unused-parameter -Wno-unused-function -Wno-unused-result -fpie -pie -fPIC -g3 -ggdb -I../../include  -I./include/sflib/ -I./include -I../../include/  -Wno-incompatible-pointer-types  -fstack-protector-all -Wl,-z,relro,-z,now -DPACKAGE -DPACKAGE_VERSION -masm=intel -rdynamic -D_FORTIFY_SOURCE=2 -O2 wcc.c -o wcc -lbfd -lelf -lcapstone
gcc: error: unrecognized command line option '-masm=intel'
make[2]: *** [Makefile:29: all] Error 1
make[2]: Leaving directory '/build/source/src/wcc'
make[1]: *** [Makefile:11: all] Error 2
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:14: all] Error 2
builder for '/nix/store/kqwsihkdmc2j3jshaw2si3myljnhh0na-wcc-unstable-2018-04-05.drv' failed with exit code 2
error: build of '/nix/store/kqwsihkdmc2j3jshaw2si3myljnhh0na-wcc-unstable-2018-04-05.drv' failed
```
