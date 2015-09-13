From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 14:51:42 +0000
Message-ID: <9840.c139884617@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139884617
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Using Nix' `ldd` on the patched libGL:

```
sven@linux-etoq:~/projects/nixpkgs/test> /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd ~/libgl-shim/libGL.so.1 | sort
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x00007f9b6ed18000)
    libX11.so.6 => not found
    libXext.so.6 => /usr/lib64/libXext.so.6 (0x00007f9b6e6d0000)
    libc.so.6 => /lib64/libc.so.6 (0x00007f9b6e320000)
    libpthread.so.0 => /lib64/libpthread.so.0 (0x00007f9b6e8e8000)
    linux-vdso.so.1 (0x00007ffd64948000)
```

And `--print-interpreter`:

```
sven@linux-etoq:~/projects/nixpkgs/test> patchelf --print-interpreter ~/libgl-shim/libGL.so.1 
cannot find section .interp
```
