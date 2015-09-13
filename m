From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 17:56:18 +0000
Message-ID: <9840.c139899590@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139899590
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing an [experimental version of `patchelf`](https://gist.github.com/ttuegel/11e34a8cb8c72cb2bb20), and doing this:

```
sven@linux-etoq:~/libgl-shim> patchelf --add-needed libX11.so.6 libGL.so.1
```

... this is the result:

```
sven@linux-etoq:~/redeclipse-1.5.3> /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd ~/libgl-shim/libGL.so.1 
    linux-vdso.so.1 (0x00007ffd02600000)
    libX11.so.6 => /usr/lib64/libX11.so.6 (0x00007fa10c290000)
    libpthread.so.0 => /lib64/libpthread.so.0 (0x00007fa10c070000)
    libXext.so.6 => /usr/lib64/libXext.so.6 (0x00007fa10be58000)
    libc.so.6 => /lib64/libc.so.6 (0x00007fa10baa8000)
    libxcb.so.1 => not found
    libdl.so.2 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libdl.so.2 (0x00007fa10b8a0000)
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x00007fa10c7e8000)
```

... compared to pre-patch:

```
sven@linux-etoq:~/redeclipse-1.5.3> /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd ~/libgl-shim/libGL.so.1 
    linux-vdso.so.1 (0x00007ffe45df0000)
    libpthread.so.0 => /lib64/libpthread.so.0 (0x00007f1658900000)
    libXext.so.6 => /usr/lib64/libXext.so.6 (0x00007f16586e8000)
    libc.so.6 => /lib64/libc.so.6 (0x00007f1658338000)
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x00007f1658d30000)
    libX11.so.6 => not found
```

... so I guess that this is going to be a recursive problem.
