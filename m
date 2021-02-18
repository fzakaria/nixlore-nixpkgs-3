From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang multilib? "clang -m32" on 64bit NixOS?
Date: Thu, 18 Feb 2021 01:10:50 +0000
Message-ID: <24136.c780963477@nixpkgs.nixlore.dev>
In-Reply-To: <24136@nixpkgs.nixlore.dev>
References: <24136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24136#issuecomment-780963477
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm facing the same issue. compiling works, but linking fails. i'm new to nixos, so i may be screwing up something.

```
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/hq3ps9kak12kw08hgacpjr4y4i9ias2l-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/libgcc.a when searching for -lgcc
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: cannot find -lgcc
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/4x7cr4gj12gccmkv6z1p76c1255rky1n-glibc-multi-2.31/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/4x7cr4gj12gccmkv6z1p76c1255rky1n-glibc-multi-2.31/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/4x7cr4gj12gccmkv6z1p76c1255rky1n-glibc-multi-2.31/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/4x7cr4gj12gccmkv6z1p76c1255rky1n-glibc-multi-2.31/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/4x7cr4gj12gccmkv6z1p76c1255rky1n-glibc-multi-2.31/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/4x7cr4gj12gccmkv6z1p76c1255rky1n-glibc-multi-2.31/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: cannot find libgcc_s.so.1
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/hq3ps9kak12kw08hgacpjr4y4i9ias2l-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/libgcc.a when searching for -lgcc
/nix/store/b10shv9yqbgps47y0n8x7l7bq8fmp1i6-binutils-2.31.1/bin/ld: cannot find -lgcc
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
