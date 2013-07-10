From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luit: fix build on stdenv-updates branch with --disable-selective-werror
Date: Wed, 10 Jul 2013 04:55:32 +0000
Message-ID: <734.c20721618@nixpkgs.nixlore.dev>
In-Reply-To: <734@nixpkgs.nixlore.dev>
References: <734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/734#issuecomment-20721618
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record / searchability, here's the build error this pull request fixes.

```
  CC     sys.o
gcc -std=gnu99 -DHAVE_CONFIG_H -I.    -Wall -Wpointer-arith -Wmissing-declarations -Wformat=2 -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Wbad-function-cast -Wold-style-definition -Wdeclaration-after-statement -Wunused -Wuninitialized -Wshadow -Wcast-qual -Wmissing-noreturn -Wmissing-format-attribute -Wredundant-decls -Werror=implicit -Werror=nonnull -Werror=init-self -Werror=main -Werror=missing-braces -Werror=sequence-point -Werror=return-type -Werror=trigraphs -Werror=array-bounds -Werror=write-strings -Werror=address -Werror=int-to-pointer-cast -Werror=pointer-to-int-cast -fno-strict-aliasing -I/nix/store/i7am82x07dbwd5ah3xv5qhmjdf79s4nk-libfontenc-1.1.1/include   -D_XOPEN_SOURCE=500 -DLOCALE_ALIAS_FILE=\"/nix/store/4xhd831hv4fc2vi0zkb3nqxdn2aj443i-luit-1.1.1/share/X11/locale/locale.alias\" -g -O2 -c sys.c
sys.c: In function 'allocatePty':
sys.c:339:5: error: implicit declaration of function 'posix_openpt' [-Werror=implicit-function-declaration]
     pty = posix_openpt(O_RDWR);
     ^
sys.c:339:5: warning: nested extern declaration of 'posix_openpt' [-Wnested-externs]
cc1: some warnings being treated as errors
make[2]: *** [sys.o] Error 1
make[2]: Leaving directory `/tmp/nix-build-luit-1.1.1.drv-0/luit-1.1.1'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-luit-1.1.1.drv-0/luit-1.1.1'
make: *** [all] Error 2
builder for `/nix/store/a4h4nn3h7z86vfkih32zvjrb82dc7w31-luit-1.1.1.drv' failed with exit code 2
```
