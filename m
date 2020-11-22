From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Sun, 22 Nov 2020 16:01:27 +0000
Message-ID: <85550.rc528355398@nixpkgs.nixlore.dev>
In-Reply-To: <85550.rc528350433@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev> <85550.rc528350433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#discussion_r528355398
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/forked-daapd.nix b/nixos/tests/forked-daapd.nix
> @@ -0,0 +1,44 @@
> +import ./make-test-python.nix ({ pkgs, ... }:

log says

```
gcc: error: unrecognized command line option '-m64'
make[1]: *** [Makefile:453: antlr3baserecognizer.lo] Error 1
make[1]: Leaving directory '/build/libantlr3c-3.4'
make: *** [Makefile:308: all] Error 2
error: --- Error --- nix-daemon
builder for '/nix/store/g93kbabwq81cx2r7hcpbvc7cy69qc0h4-libantlr3c-3.4.drv' failed with exit code 2; last 10 log lines:
  building
  build flags: SHELL=/nix/store/93xwsgby6fchr8a58ckgcm2lf4nkv6fl-bash-4.4-p23/bin/bash
  make  all-am
  make[1]: Entering directory '/build/libantlr3c-3.4'
  /nix/store/93xwsgby6fchr8a58ckgcm2lf4nkv6fl-bash-4.4-p23/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -Iinclude    -m64  -O2  -Wall -c -o antlr3baserecognizer.lo `test -f 'src/antlr3baserecognizer.c' || echo './'`src/antlr3baserecognizer.c
  libtool: compile:  gcc -DHAVE_CONFIG_H -I. -Iinclude -m64 -O2 -Wall -c src/antlr3baserecognizer.c  -fPIC -DPIC -o .libs/antlr3baserecognizer.o
  gcc: error: unrecognized command line option '-m64'
  make[1]: *** [Makefile:453: antlr3baserecognizer.lo] Error 1
  make[1]: Leaving directory '/build/libantlr3c-3.4'
  make: *** [Makefile:308: all] Error 2
```

Seems like it's not the test but `libantlr`'s build process
