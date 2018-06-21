From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: init at 0.6rc1
Date: Thu, 21 Jun 2018 03:10:45 +0000
Message-ID: <42318.c398962442@nixpkgs.nixlore.dev>
In-Reply-To: <42318@nixpkgs.nixlore.dev>
References: <42318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42318#issuecomment-398962442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42318&attempt_id=94a3aac3-07a1-4107-852f-fae75de45e47)

Attempted: clightning

Partial log (click to expand)
```
gcc -DBINTOPKGLIBEXECDIR='"'../libexec/c-lightning'"' -Werror -Wall -Wundef -Wmissing-prototypes -Wmissing-declarations -Wstrict-prototypes -Wold-style-definition -std=gnu11 -g -fstack-protector -I ccan -I external/libsodium/src/libsodium/include -I external/libwally-core/include/ -I external/libwally-core/src/secp256k1/include/ -I external/jsmn/ -I external/libbase58/ -I external/libbacktrace/ -I external/libbacktrace-build -I . -I/usr/local/include    -DSHACHAIN_BITS=48 -DJSMN_PARENT_LINKS  -DCOMPAT_V052=1 -c -o ccan-timer.o ccan/ccan/timer/timer.c
tools/generate-wire.py hsmd/gen_hsm_client_wire.h hsm_client_wire_type< hsmd/hsm_client_wire_csv > hsmd/gen_hsm_client_wire.c
tools/generate-wire.py common/gen_status_wire.h status < common/status_wire.csv > common/gen_status_wire.c
/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash: tools/generate-wire.py: /usr/bin/env: bad interpreter: No such file or directory
/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash: tools/generate-wire.py: /usr/bin/env: bad interpreter: No such file or directory
make: *** [hsmd/Makefile:64: hsmd/gen_hsm_client_wire.c] Error 126
make: *** Waiting for unfinished jobs....
make: *** [common/Makefile:75: common/gen_status_wire.c] Error 126
builder for '/nix/store/hi6lph1rfwpqlxd0fngrclimjnhjknjg-clightning-0.6rc1.drv' failed with exit code 2
error: build of '/nix/store/hi6lph1rfwpqlxd0fngrclimjnhjknjg-clightning-0.6rc1.drv' failed
```
