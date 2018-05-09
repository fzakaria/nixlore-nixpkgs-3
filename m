From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: init at 3.7.0b1
Date: Wed, 09 May 2018 15:04:54 +0000
Message-ID: <34231.c387770508@nixpkgs.nixlore.dev>
In-Reply-To: <34231@nixpkgs.nixlore.dev>
References: <34231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34231#issuecomment-387770508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34231&attempt_id=519ccf06-6657-4d47-9c7b-7e5989ee01bf)

Attempted: python37

Partial log (click to expand)
```
    pid = forkpty(&master_fd, NULL, NULL, NULL);
          ^
./Modules/posixmodule.c:6234:11: warning: this function declaration is not a prototype [-Wstrict-prototypes]
clang -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes    -std=c99 -Wextra -Wno-unused-result -Wno-unused-parameter -Wno-missing-field-initializers -Werror=implicit-function-declaration   -I. -I./Include -I/nix/store/byjz3zsj2397x4bllp4axqcnc517jdl7-zlib-1.2.11-dev/include -I/nix/store/qggzkch99ab8dnzyv1dflvl97mqxqcd2-bzip2-1.0.6.0.1-dev/include -I/nix/store/lszb9xprsaj0qbb61i2603yhags07x3m-expat-2.2.5-dev/include -I/nix/store/gls4179iw8xlrvm3qwr3cwzpgy5rdshf-xz-5.2.3-dev/include -I/nix/store/si0g5b52xhrpdd8xjd67xdpskfgfscid-libffi-3.2.1-dev/include -I/nix/store/33pspxxdp0jc0q1hd4k629mpxi39f4f4-gdbm-1.14.1/include -I/nix/store/6xmmwfkbb1g0g420ndjr6bjd5sxx9wgf-sqlite-3.22.0-dev/include -I/nix/store/nblby1iqln9grw4yb03fmprch4k0kv48-readline-6.3p08-dev/include -I/nix/store/926k3c6zc5i7xv6f2fk15p408cs5hqld-ncurses-6.1-dev/include -I/nix/store/pf16lx06p07zklkdra52p7b5akpd35qj-openssl-1.0.2o-dev/include -I/nix/store/fgbq3pqgw4xqifc75wmvsz6vrs0z2pk1-CF-osx-10.10.5/include -I/nix/store/2yipfqi0jkvfnk69rih2dzccf01ly1jw-configd-osx-10.8.5/include -I/nix/store/byjz3zsj2397x4bllp4axqcnc517jdl7-zlib-1.2.11-dev/include -I/nix/store/qggzkch99ab8dnzyv1dflvl97mqxqcd2-bzip2-1.0.6.0.1-dev/include -I/nix/store/lszb9xprsaj0qbb61i2603yhags07x3m-expat-2.2.5-dev/include -I/nix/store/gls4179iw8xlrvm3qwr3cwzpgy5rdshf-xz-5.2.3-dev/include -I/nix/store/si0g5b52xhrpdd8xjd67xdpskfgfscid-libffi-3.2.1-dev/include -I/nix/store/33pspxxdp0jc0q1hd4k629mpxi39f4f4-gdbm-1.14.1/include -I/nix/store/6xmmwfkbb1g0g420ndjr6bjd5sxx9wgf-sqlite-3.22.0-dev/include -I/nix/store/nblby1iqln9grw4yb03fmprch4k0kv48-readline-6.3p08-dev/include -I/nix/store/926k3c6zc5i7xv6f2fk15p408cs5hqld-ncurses-6.1-dev/include -I/nix/store/pf16lx06p07zklkdra52p7b5akpd35qj-openssl-1.0.2o-dev/include -I/nix/store/fgbq3pqgw4xqifc75wmvsz6vrs0z2pk1-CF-osx-10.10.5/include -I/nix/store/2yipfqi0jkvfnk69rih2dzccf01ly1jw-configd-osx-10.8.5/include   -c ./Modules/_sre.c -o Modules/_sre.o
2 warnings and 2 errors generated.
make: *** [Makefile:1793: Modules/posixmodule.o] Error 1
make: *** Waiting for unfinished jobs....
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
builder for '/nix/store/9jp2akl2w46lscky4d0g6vrj2fg2ijsz-python3-3.7.0b4.drv' failed with exit code 2
error: build of '/nix/store/9jp2akl2w46lscky4d0g6vrj2fg2ijsz-python3-3.7.0b4.drv' failed
```
