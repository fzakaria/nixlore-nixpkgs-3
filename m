From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 17:07:20 +0000
Message-ID: <9840.c139895754@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139895754
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be, for host `ldd` and Nix `ldd` respectively:

```
sven@linux-etoq:~/redeclipse-1.5.3> ldd `~/find-libgl.sh` | sort
    /lib64/ld-linux-x86-64.so.2 (0x00007f7ae5530000)
    libX11.so.6 => /usr/lib64/libX11.so.6 (0x00007f7ae47d8000)
    libXau.so.6 => /usr/lib64/libXau.so.6 (0x00007f7ae41a8000)
    libXext.so.6 => /usr/lib64/libXext.so.6 (0x00007f7ae4ec8000)
    libc.so.6 => /lib64/libc.so.6 (0x00007f7ae4b18000)
    libdl.so.2 => /lib64/libdl.so.2 (0x00007f7ae43b0000)
    libpthread.so.0 => /lib64/libpthread.so.0 (0x00007f7ae50e0000)
    libxcb.so.1 => /usr/lib64/libxcb.so.1 (0x00007f7ae45b8000)
    linux-vdso.so.1 (0x00007ffd259c8000)
sven@linux-etoq:~/redeclipse-1.5.3> /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd `~/find-libgl.sh` | sort
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x00007ff59f1f8000)
    libXext.so.6 => not found
    libc.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libc.so.6 (0x00007ff59ea38000)
    libpthread.so.0 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libpthread.so.0 (0x00007ff59edd8000)
    linux-vdso.so.1 (0x00007ffc0c318000)

```

... so, that doesn't really tell us much more...
