From: "cblp" <cblp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7.8 build fails on OSX Yosemite
Date: Thu, 15 Jan 2015 10:01:54 +0000
Message-ID: <4934.c70063542@nixpkgs.nixlore.dev>
In-Reply-To: <4934@nixpkgs.nixlore.dev>
References: <4934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4934#issuecomment-70063542
X-GitHub-Login: cblp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
installing ‘python3-3.4.2’
these derivations will be built:
  /nix/store/gbl74nwkw7ibcm7z6vr33i7nzllpk129-python3-3.4.2.drv
...
building Modules/_codecsmodule.o
./Modules/posixmodule.c:2349:18: warning: implicit declaration of function 'fstatat' is invalid in C99 [-Wimplicit-function-declaration]
        result = fstatat(dir_fd, path->narrow, &st,
                 ^
./Modules/posixmodule.c:2350:48: error: use of undeclared identifier 'AT_SYMLINK_NOFOLLOW'
                         follow_symlinks ? 0 : AT_SYMLINK_NOFOLLOW);
                                               ^
./Modules/posixmodule.c:2697:22: error: use of undeclared identifier 'AT_SYMLINK_NOFOLLOW'
            flags |= AT_SYMLINK_NOFOLLOW;
                     ^
./Modules/posixmodule.c:2699:22: error: use of undeclared identifier 'AT_EACCESS'
            flags |= AT_EACCESS;
                     ^
./Modules/posixmodule.c:2700:18: warning: implicit declaration of function 'faccessat' is invalid in C99 [-Wimplicit-function-declaration]
        result = faccessat(dir_fd, path->narrow, mode, flags);
                 ^
./Modules/posixmodule.c:2990:18: warning: implicit declaration of function 'fchmodat' is invalid in C99 [-Wimplicit-function-declaration]
        result = fchmodat(dir_fd, path.narrow, mode,
                 ^
cc -Wno-unused-result -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes    -Werror=declaration-after-statement   -I. -IInclude -I./Include -I/nix/store/lbrpq5s110s4i3x7cc39jy00mz59hcpc-zlib-1.2.8/include -I/nix/store/janpyalyabnld1zj2sfh3dc4zhkn5764-bzip2-1.0.6/include -I/nix/store/z9z0aq6blrqkj3h7y6rscrqhdf9rf4bj-xz-5.0.7/include -I/nix/store/yn9hk51c5nmkvsmrs058qd0ivh7qnq2x-gdbm-1.11/include -I/nix/store/9i9gaaddb9rc3llykf4dsb07k0p6zj2c-sqlite-3.8.7.1/include -I/nix/store/ajkbb3ckx6faj123l2ikdn0rz8sdwnhr-db-5.3.28/include -I/nix/store/r7xi5mph1cglxg3lfqrka2pkzzvcxrph-readline-6.3p08/include -I/nix/store/lcahmyh5v01a6bz6r916x5010pspb22g-ncurses-5.9/include -I/nix/store/jh5mj0q345kjybhsbcn5iql7pymj017c-openssl-1.0.1j/include -I/nix/store/b9faffs3cfgrd80jx2bq6g14dq8haic1-tcl-8.5.15/include -I/nix/store/adv4jnyf0a83hc8cfxddigpkyr5qglyv-tk-8.5.15/include -I/nix/store/3ax5fail4sf1hjz36xwm3zgkjpbcc91b-libX11-1.6.2/include -I/nix/store/akaji019xd0hb4vdyndy0n4mw8agpmy3-xproto-7.0.26/include   -DPy_BUILD_CORE  -c ./Modules/_codecsmodule.c -o Modules/_codecsmodule.o
...
```

Seems like it must depend on glibc to find `sys/stat.h`.
