From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hmatrix: broken libgfortran linkage
Date: Fri, 27 Oct 2017 16:25:16 +0000
Message-ID: <30867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30867
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I compile self little package with `hmatrix` in dependencies and get troubles with linkage:

```
.../lts-9.10/8.0.2/bin/robodist: error while loading shared libraries: libgfortran.so.3: cannot open shared object file: No such file or directory
```

```bash
$ ldd executable
        linux-vdso.so.1 (0x00007ffe9feea000)
        libblas.so => /nix/store/wgryyb0rx955fimy9qk2k74cw0092m44-blas-3.5.0/lib/libblas.so (0x00007fd9f29bb000)
        libm.so.6 => /nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libm.so.6 (0x00007fd9f26a8000)
        libgmp.so.10 => /nix/store/h4hz48cvx05f1gw6mcqrdkxvq8b2s2d5-gmp-6.1.2/lib/libgmp.so.10 (0x00007fd9f2415000)
        librt.so.1 => /nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/librt.so.1 (0x00007fd9f220d000)
        libdl.so.2 => /nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libdl.so.2 (0x00007fd9f2009000)
        libpthread.so.0 => /nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libpthread.so.0 (0x00007fd9f1deb000)
        libc.so.6 => /nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libc.so.6 (0x00007fd9f1a4c000)
        /nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/ld-linux-x86-64.so.2 (0x00007fd9f2c11000)
        libgfortran.so.3 => not found
        libgfortran.so.3 => /nix/store/b2dny33b8sdx6rw2l1gfa00a244nm37s-gfortran-6.4.0-lib/lib/libgfortran.so.3 (0x00007fd9f1727000)
        libgcc_s.so.1 => /nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libgcc_s.so.1 (0x00007fd9f1511000)
        libquadmath.so.0 => /nix/store/b2dny33b8sdx6rw2l1gfa00a244nm37s-gfortran-6.4.0-lib/lib/libquadmath.so.0 (0x00007fd9f12d2000)
```

In my opinion linkage broken in

```
       libgfortran.so.3 => not found
       libgfortran.so.3 => /nix/store/b2dny33b8sdx6rw2l1gfa00a244nm37s-gfortran-6.4.0-lib/lib/libgfortran.so.3 (0x00007fd9f1727000)
```

### Steps to reproduce

Compile haskell executable with hmatrix as dependency.

## Technical details

* System: 17.09.1869.cd9ce6dd60 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1869.cd9ce6dd60
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30867
