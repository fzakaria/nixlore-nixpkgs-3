From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Really obscure rust crash when compiling seemingly innocent library
Date: Fri, 14 Jul 2017 00:52:27 +0000
Message-ID: <27370.c315240016@nixpkgs.nixlore.dev>
In-Reply-To: <27370@nixpkgs.nixlore.dev>
References: <27370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27370#issuecomment-315240016
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
grahamc@Morbo> nix-build ./test.nix                                                                                                   ~
these derivations will be built:
  /nix/store/s7gkqkbxl7z4ks6i2yk42sn2nj0riz7b-repro.drv
building path(s) ‘/nix/store/ysslzmsm9khw37snnz97kw5q340sd0lp-repro’
/nix/store/ysslzmsm9khw37snnz97kw5q340sd0lp-repro
grahamc@Morbo> ldd /nix/store/ysslzmsm9khw37snnz97kw5q340sd0lp-repro/libjwjyv8lmzh7x1hdjg0y8iwn9y7jzpqkx_repro.so                     ~
	linux-vdso.so.1 (0x00007fff731c3000)
	libdl.so.2 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libdl.so.2 (0x00007f2029fdd000)
	libpthread.so.0 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libpthread.so.0 (0x00007f2029dbf000)
	libgcc_s.so.1 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libgcc_s.so.1 (0x00007f2029ba9000)
	libc.so.6 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libc.so.6 (0x00007f202980a000)
	/nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib64/ld-linux-x86-64.so.2 (0x0000561c14652000)

```
