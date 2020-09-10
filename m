From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.compiler-rt does not compile on i686
Date: Thu, 10 Sep 2020 17:52:15 +0000
Message-ID: <85622.c690577023@nixpkgs.nixlore.dev>
In-Reply-To: <85622@nixpkgs.nixlore.dev>
References: <85622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85622#issuecomment-690577023
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _suspect_ that since https://github.com/NixOS/nixpkgs/commit/ff642c5694881f5009232f85e956edeeb89e0f97 (and previously https://github.com/NixOS/nixpkgs/commit/40000ebb4bc11948b7cb551237ee9d4f3ccbd5ae) `llvmPackages.compiler-rt` on i686 is really only building the bare minimum:

```
$ find /nix/store/h657khg97zc2x1r9wmpvbzr12gfn9n23-compiler-rt-9.0.1
/nix/store/h657khg97zc2x1r9wmpvbzr12gfn9n23-compiler-rt-9.0.1
/nix/store/h657khg97zc2x1r9wmpvbzr12gfn9n23-compiler-rt-9.0.1/lib
/nix/store/h657khg97zc2x1r9wmpvbzr12gfn9n23-compiler-rt-9.0.1/lib/linux
/nix/store/h657khg97zc2x1r9wmpvbzr12gfn9n23-compiler-rt-9.0.1/lib/linux/libclang_rt.builtins-i686.a
```

whereas on `release-20.03`:

```
$ find /nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1                                                                                                                                                                                                                                                                              
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib                                                                                                                                                                                                                                                                          
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.ubsan_standalone-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.stats_client-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.safestack-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.scudo-i386.so
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.scudo_standalone_cxx-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.asan_cxx-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.cfi_diag-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.fuzzer-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.asan-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.ubsan_standalone-i386.so
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/clang_rt.crtend-i386.o
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.ubsan_minimal-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.scudo_cxx_minimal-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.stats-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.scudo_standalone-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.scudo_cxx-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.gwp_asan-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.asan-i386.so
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.ubsan_minimal-i386.so
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.scudo-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.ubsan_standalone_cxx-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.scudo_minimal-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/clang_rt.crtbegin-i386.o
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.asan-preinit-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.cfi-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.builtins-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.scudo_minimal-i386.so
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.lsan-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.fuzzer_no_main-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/lib/linux/libclang_rt.profile-i386.a
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/share
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/share/asan_blacklist.txt
/nix/store/wr9i7hvv79ha14y3r98482zad8qan6in-compiler-rt-9.0.1/share/cfi_blacklist.txt
```

Missing are asan, ubsan related libs and much more.

I should probably open a new issue for this.
