From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 17:22:13 +0000
Message-ID: <9840.c139896944@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139896944
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sven@linux-etoq:~/redeclipse-1.5.3> ldd ~/libgl-shim/libGL.so.1 
    linux-vdso.so.1 (0x00007ffe833c0000)
    libpthread.so.0 => /lib64/libpthread.so.0 (0x00007f23d95f8000)
    libXext.so.6 => /usr/lib64/libXext.so.6 (0x00007f23d93e0000)
    libc.so.6 => /lib64/libc.so.6 (0x00007f23d9030000)
    /lib64/ld-linux-x86-64.so.2 (0x00007f23d9a28000)
    libX11.so.6 => /usr/lib64/libX11.so.6 (0x00007f23d8cc0000)
    libxcb.so.1 => /usr/lib64/libxcb.so.1 (0x00007f23d8aa0000)
    libdl.so.2 => /lib64/libdl.so.2 (0x00007f23d8898000)
    libXau.so.6 => /usr/lib64/libXau.so.6 (0x00007f23d8690000)
```

And I just verified that the Nix `ldd` _really_ still isn't finding it:

```
sven@linux-etoq:~/redeclipse-1.5.3> /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd ~/libgl-shim/libGL.so.1 
    linux-vdso.so.1 (0x00007ffe45df0000)
    libpthread.so.0 => /lib64/libpthread.so.0 (0x00007f1658900000)
    libXext.so.6 => /usr/lib64/libXext.so.6 (0x00007f16586e8000)
    libc.so.6 => /lib64/libc.so.6 (0x00007f1658338000)
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x00007f1658d30000)
    libX11.so.6 => not found
```
