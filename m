From: "LBensman" <LBensman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgsStatic.jemalloc` fails to build.
Date: Thu, 27 Feb 2020 18:27:42 +0000
Message-ID: <81197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81197
X-GitHub-Login: LBensman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Describe the bug
Definition for `pkgsStatic.jemalloc` fails to build.

# To Reproduce
Steps to reproduce the behavior:
1. Execute `nix-build -E '(import <nixpkgs>{}).pkgsStatic.jemalloc'`

Build fails with:
```
x86_64-unknown-linux-musl-ar: `u' modifier ignored since `D' is the default (see `U')
x86_64-unknown-linux-musl-gcc -shared -Wl,-soname,libjemalloc.so.2  -o lib/libjemalloc.so.2 src/jemalloc.pic.o src/arena.pic.o src/background_thread.pic.o src/base.pic.o src/bin.pic.o src/bitmap.pic.o src/ckh.pic.o src/ctl.pic.o src/div.pic.o src/extent.pic.o src/extent_dss.pic.o src/extent_mmap.pic.o src/hash.pic.o src/hooks.pic.o src/large.pic.o src/log.pic.o src/malloc_io.pic.o src/mutex.pic.o src/mutex_pool.pic.o src/nstime.pic.o src/pages.pic.o src/prng.pic.o src/prof.pic.o src/rtree.pic.o src/stats.pic.o src/sz.pic.o src/tcache.pic.o src/ticker.pic.o src/tsd.pic.o src/witness.pic.o src/jemalloc_cpp.pic.o  -lstdc++ -lpthread
/nix/store/9wfys2786kmc1z4dqy0a6g151s4q9vb6-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/hlxj5nr7ghbrxwj4pc91nsijmkv0b7qa-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.2.0/lib/gcc/x86_64-unknown-linux-musl/9.2.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
/nix/store/9wfys2786kmc1z4dqy0a6g151s4q9vb6-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/hlxj5nr7ghbrxwj4pc91nsijmkv0b7qa-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.2.0/lib/gcc/x86_64-unknown-linux-musl/9.2.0/crtend.o: relocation R_X86_64_32 against `.ctors' can not be used when making a shared object; recompile with -fPIC
/nix/store/9wfys2786kmc1z4dqy0a6g151s4q9vb6-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: final link failed: nonrepresentable section on output
collect2: error: ld returned 1 exit status
make: *** [Makefile:387: lib/libjemalloc.so.2] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/kpp78fa9yrpgd5gvp00725k0aqfxsp8s-jemalloc-5.1.0-x86_64-unknown-linux-musl.drv' failed with exit code 2
error: build of '/nix/store/kpp78fa9yrpgd5gvp00725k0aqfxsp8s-jemalloc-5.1.0-x86_64-unknown-linux-musl.drv' failed
```
# Expected behavior
Default definition builds out-of-the-box, either directly or by reference as dependency.

# Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.125-linuxkit`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixpkgs-20.03beta321.be346a1f4bd"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81197
