From: "whereswaldon" <whereswaldon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3.7 fails to build on darwin
Date: Mon, 16 Jul 2018 17:07:57 +0000
Message-ID: <43619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43619
X-GitHub-Login: whereswaldon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The build for python 3.7 crashes on macOS 10.13.6


### Steps to reproduce
`nix-env -i python3`

Build crashes with:
```
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall    -std=c99 -Wextra -Wno-unused-result -Wno-unused-parameter -Wno-missing-field-initializers -Wstrict-prototypes -Werror=implicit-function-declaration   -I. -I./Include -I/nix/store/szj9fv91i1sblw4axhx53hqfy4hh0ivb-zlib-1.2.11-dev/include -I/nix/store/c2slaryxv1jq9w1pxfd7hajay8r48zj8-bzip2-1.0.6.0.1-dev/include -I/nix/store/hjymhn8cwkk99cjdavrb2lq6jkki2src-expat-2.2.5-dev/include -I/nix/store/vv9ic6qxcgw17wd2dv5biqr44dhmiv9h-xz-5.2.4-dev/include -I/nix/store/79ipy4rzw9clfdaqbc5gzzhn5b91n0jk-libffi-3.2.1-dev/include -I/nix/store/00z6mf4zyyni49vlgzfgg2v1gcapd371-gdbm-1.14.1/include -I/nix/store/71shr5idq68zl3g93rds6k4aalvsr2jd-sqlite-3.24.0-dev/include -I/nix/store/6f9ia20qd4b4dix1fdnshzbpyr1znpmp-readline-6.3p08-dev/include -I/nix/store/qr7cj3ip4anzjqx4xgs228jb22zjvc7g-ncurses-6.1-dev/include -I/nix/store/wy2vbnxpzd82lm1frrik50cvg8xry9xa-openssl-1.0.2o-dev/include -I/nix/store/9ysqjk1k7xndmwqfpa1wx36dz1r8wcmk-CF-osx-10.10.5/include -I/nix/store/ifq5nj04cxqmaj8ibivzlb25d7r5f0mh-configd-osx-10.8.5/include -I/nix/store/szj9fv91i1sblw4axhx53hqfy4hh0ivb-zlib-1.2.11-dev/include -I/nix/store/c2slaryxv1jq9w1pxfd7hajay8r48zj8-bzip2-1.0.6.0.1-dev/include -I/nix/store/hjymhn8cwkk99cjdavrb2lq6jkki2src-expat-2.2.5-dev/include -I/nix/store/vv9ic6qxcgw17wd2dv5biqr44dhmiv9h-xz-5.2.4-dev/include -I/nix/store/79ipy4rzw9clfdaqbc5gzzhn5b91n0jk-libffi-3.2.1-dev/include -I/nix/store/00z6mf4zyyni49vlgzfgg2v1gcapd371-gdbm-1.14.1/include -I/nix/store/71shr5idq68zl3g93rds6k4aalvsr2jd-sqlite-3.24.0-dev/include -I/nix/store/6f9ia20qd4b4dix1fdnshzbpyr1znpmp-readline-6.3p08-dev/include -I/nix/store/qr7cj3ip4anzjqx4xgs228jb22zjvc7g-ncurses-6.1-dev/include -I/nix/store/wy2vbnxpzd82lm1frrik50cvg8xry9xa-openssl-1.0.2o-dev/include -I/nix/store/9ysqjk1k7xndmwqfpa1wx36dz1r8wcmk-CF-osx-10.10.5/include -I/nix/store/ifq5nj04cxqmaj8ibivzlb25d7r5f0mh-configd-osx-10.8.5/include   -DPy_BUILD_CORE -c ./Modules/posixmodule.c -o Modules/posixmodule.o
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
./Modules/posixmodule.c:5924:9: error: implicit declaration of function 'openpty' is invalid in C99 [-Werror,-Wimplicit-function-declaration]
    if (openpty(&master_fd, &slave_fd, NULL, NULL, NULL) != 0)
        ^
./Modules/posixmodule.c:5924:9: note: did you mean 'openat'?
/nix/store/q819d3vjz7vswpvkrfa9gck3ys8rmvcj-Libsystem-osx-10.11.6/include/sys/fcntl.h:480:5: note: 'openat' declared here
int     openat(int, const char *, int, ...) __DARWIN_NOCANCEL(openat) __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_8_0);
        ^
./Modules/posixmodule.c:5924:9: warning: this function declaration is not a prototype [-Wstrict-prototypes]
    if (openpty(&master_fd, &slave_fd, NULL, NULL, NULL) != 0)
        ^
./Modules/posixmodule.c:6018:11: error: implicit declaration of function 'forkpty' is invalid in C99 [-Werror,-Wimplicit-function-declaration]
    pid = forkpty(&master_fd, NULL, NULL, NULL);
          ^
./Modules/posixmodule.c:6018:11: warning: this function declaration is not a prototype [-Wstrict-prototypes]
2 warnings and 2 errors generated.
make: *** [Makefile:1793: Modules/posixmodule.o] Error 1
builder for '/nix/store/kcnp80cn65m66360m6hrzka2my49848p-python3-3.7.0.drv' failed with exit code 2
error: build of '/nix/store/kcnp80cn65m66360m6hrzka2my49848p-python3-3.7.0.drv' failed
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
bash-3.2$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixpkgs-18.09pre144732.2171fc4d55b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43619
