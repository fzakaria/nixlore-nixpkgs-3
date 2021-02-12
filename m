From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Fri, 12 Feb 2021 10:57:01 +0000
Message-ID: <36947.c778125817@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-778125817
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, i have arrived here while trying to use `clang` to build an `i686` executable on an `x86_64` platform. it's probably not directly related, but still, this might be useful input for you.

it's a project that can also be built without linking to `libc` (directly talking to the linux kernel), hence the `crt1.o` mess in the shell hook. the nix part can most probably be done better, but i'm new to nix.
```
lang -O3 -Qunused-arguments -m32 --target=i686-linux-gnu -o build/llvm-libc/i686-linux-gnu/eval0  build/llvm-libc/32bit-le/eval0.ll
warning: overriding the module target triple with i386-unknown-linux-gnu [-Woverride-module]
1 warning generated.
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/hq3ps9kak12kw08hgacpjr4y4i9ias2l-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/libgcc.a when searching for -lgcc
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: cannot find -lgcc
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: cannot find libgcc_s.so.1
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/hq3ps9kak12kw08hgacpjr4y4i9ias2l-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/libgcc.a when searching for -lgcc
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: cannot find -lgcc
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
my `shell.nix`:
```
{ pkgs            ? import <nixpkgs> {},
  pkgsx86_64Linux ? import <nixpkgs> { system = "x86_64-linux"; },
  pkgsi686Linux   ? import <nixpkgs> { system = "i686-linux"; }
}:

pkgs.multiStdenv.mkDerivation {
  name = "maru";

  buildInputs = with pkgs;
    [
      coreutils time ncurses posix_man_pages bash-completion less
      gitFull diffutils
      gnumake
      gdb binutils
      llvm_11 clang_11

      # keep this line if you use bash
      bashInteractive
    ];

  # TODO this doesn't work: make TARGET_CPU=i686 TARGET_VENDOR=linux TARGET_OS=gnu test-bootstrap-llvm eval-llvm || beep
  # https://github.com/NixOS/nixpkgs/issues/36947
  # Programs should be finding it from ${gcc.lib}/lib/libgcc.so
  # 
  # NIX_LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath (with pkgsi686Linux; [
  #   libgcc.out
  # ]);
  # NIX_LDFLAGS_FOR_TARGET = "-L ${pkgsi686Linux.libgcc.out}/lib/ -L ${pkgsi686Linux.glibc.out}/lib/";

  shellHook = ''
    mkdir -p build
    # KLUDGE? or not? is there a better way?
    mkdir -p build/x86-linux/i386-linux-gnu/ \
             build/llvm-linux/x86_64-linux-gnu/ \
             build/llvm-linux/i686-linux-gnu/
    cp ${pkgsi686Linux.glibc}/lib/crt1.o build/x86-linux/i386-linux-gnu/
    cp ${pkgsi686Linux.glibc}/lib/crt1.o build/llvm-linux/i686-linux-gnu/
    cp ${pkgsx86_64Linux.glibc}/lib/crt1.o build/llvm-linux/x86_64-linux-gnu/
    chmod +w build/x86-linux/i386-linux-gnu/* build/llvm-linux/x86_64-linux-gnu/* build/llvm-linux/i686-linux-gnu/*
  '';
}
```
