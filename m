From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 1.9.5 -> 1.9.7
Date: Thu, 13 Jul 2017 13:28:19 +0000
Message-ID: <27293.c315077528@nixpkgs.nixlore.dev>
In-Reply-To: <27293@nixpkgs.nixlore.dev>
References: <27293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27293#issuecomment-315077528
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the gems where the error messages originate need `patchelf` to find dynamically linked libraries, probably:

```

$  ldd ./embedded/gems/gems/unf_ext-0.0.7.4/lib/unf_ext.so
        linux-vdso.so.1 (0x00007ffd86bbc000)
        libruby.so.2.3 => not found
        libstdc++.so.6 => not found
        libpthread.so.0 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/libpthread.so.0 (0x00007f9c3f148000)
        librt.so.1 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/librt.so.1 (0x00007f9c3ef40000)
        libdl.so.2 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/libdl.so.2 (0x00007f9c3ed3a000)
        libcrypt.so.1 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/libcrypt.so.1 (0x00007f9c3eaff000)
        libm.so.6 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/libm.so.6 (0x00007f9c3e7ec000)
        libc.so.6 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/libc.so.6 (0x00007f9c3e44d000)
        libgcc_s.so.1 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/libgcc_s.so.1 (0x00007f9c3e237000)
        /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib64/ld-linux-x86-64.so.2 (0x0000556788d45000)
$ ldd ./embedded/gems/gems/ffi-1.9.18/ext/ffi_c/ffi_c.so
        linux-vdso.so.1 (0x00007ffe101ae000)
        libruby.so.2.3 => not found
        libffi.so.6 => not found
        libpthread.so.0 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/libpthread.so.0 (0x00007f3129811000)
        librt.so.1 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/librt.so.1 (0x00007f3129609000)
        libdl.so.2 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/libdl.so.2 (0x00007f3129403000)
        libcrypt.so.1 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/libcrypt.so.1 (0x00007f31291c8000)
        libm.so.6 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/libm.so.6 (0x00007f3128eb5000)
        libc.so.6 => /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib/libc.so.6 (0x00007f3128b16000)
        /nix/store/20msidpx6ydhif01jzaqlj31c83m4173-glibc-2.25/lib64/ld-linux-x86-64.so.2 (0x00005576c0535000)

```
