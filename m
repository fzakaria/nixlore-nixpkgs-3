From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shared libraries produced by GHC can't see libffi libraries
Date: Wed, 16 Oct 2013 21:16:51 +0000
Message-ID: <1081.c26459442@nixpkgs.nixlore.dev>
In-Reply-To: <1081@nixpkgs.nixlore.dev>
References: <1081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1081#issuecomment-26459442
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is that libHSrts_debug-ghc7.6.3.so lacks a proper RPATH:
```
# ldd /nix/store/xq36g6s6gy2ww14pqaspvm6ma98n6dc3-ghc-7.6.3/lib/ghc-7.6.3/libHSrts_debug-ghc7.6.3.so
        linux-vdso.so.1 (0x00007fffde198000)
        libffi.so.6 => not found
        libm.so.6 => /nix/store/zm4bhsm8lprkzvrjgqr0klfkvr21als4-glibc-2.17/lib/libm.so.6 (0x00007fe475c0f000)
        librt.so.1 => /nix/store/zm4bhsm8lprkzvrjgqr0klfkvr21als4-glibc-2.17/lib/librt.so.1 (0x00007fe475a06000)
        libdl.so.2 => /nix/store/zm4bhsm8lprkzvrjgqr0klfkvr21als4-glibc-2.17/lib/libdl.so.2 (0x00007fe475802000)
        libc.so.6 => /nix/store/zm4bhsm8lprkzvrjgqr0klfkvr21als4-glibc-2.17/lib/libc.so.6 (0x00007fe475452000)
        libpthread.so.0 => /nix/store/zm4bhsm8lprkzvrjgqr0klfkvr21als4-glibc-2.17/lib/libpthread.so.0 (0x00007fe475235000)
        /nix/store/zm4bhsm8lprkzvrjgqr0klfkvr21als4-glibc-2.17/lib64/ld-linux-x86-64.so.2 (0x00007fe4761a0000)
```
So applications that link against libHSrts_debug-ghc7.6.3.so will fail unless they explicitly link against libffi themselves.

This suggests that GHC should be built with NIX_LDFLAGS set to `-rpath $out/lib/ghc-<version>` or something like that.

(Ping @peti, @kosmikus)
