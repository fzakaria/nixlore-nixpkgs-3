From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 17:17:26 +0000
Message-ID: <9840.c139896672@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139896672
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. The command I used was:

```
patchelf --set-rpath /lib:/usr/lib:/lib64:/usr/lib64 ~/libgl-shim/libGL.so.1
```

Here's the previous output, without `sort`:

```
sven@linux-etoq:~/redeclipse-1.5.3> ldd `~/find-libgl.sh`       
    linux-vdso.so.1 (0x00007ffc86938000)
    libpthread.so.0 => /lib64/libpthread.so.0 (0x00007f217b290000)
    libXext.so.6 => /usr/lib64/libXext.so.6 (0x00007f217b078000)
    libc.so.6 => /lib64/libc.so.6 (0x00007f217acc8000)
    /lib64/ld-linux-x86-64.so.2 (0x00007f217b6e0000)
    libX11.so.6 => /usr/lib64/libX11.so.6 (0x00007f217a988000)
    libxcb.so.1 => /usr/lib64/libxcb.so.1 (0x00007f217a768000)
    libdl.so.2 => /lib64/libdl.so.2 (0x00007f217a560000)
    libXau.so.6 => /usr/lib64/libXau.so.6 (0x00007f217a358000)
sven@linux-etoq:~/redeclipse-1.5.3> /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd `~/find-libgl.sh`       
    linux-vdso.so.1 (0x00007ffea3780000)
    libpthread.so.0 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libpthread.so.0 (0x00007f5b60208000)
    libXext.so.6 => not found
    libc.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libc.so.6 (0x00007f5b5fe68000)
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x00007f5b60628000)
```
