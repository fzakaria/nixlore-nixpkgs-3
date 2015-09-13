From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 18:00:06 +0000
Message-ID: <9840.c139900017@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139900017
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing this:

```
sven@linux-etoq:~/libgl-shim> patchelf --add-needed libxcb.so.1 libGL.so.1
sven@linux-etoq:~/libgl-shim> patchelf --add-needed libXau.so.6 libGL.so.1
```

... this is the result:

```
sven@linux-etoq:~/redeclipse-1.5.3> /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd ~/libgl-shim/libGL.so.1 
    linux-vdso.so.1 (0x00007fff320c0000)
    libXau.so.6 => /usr/lib64/libXau.so.6 (0x00007ff6ad580000)
    libxcb.so.1 => /usr/lib64/libxcb.so.1 (0x00007ff6ad360000)
    libX11.so.6 => /usr/lib64/libX11.so.6 (0x00007ff6ad020000)
    libpthread.so.0 => /lib64/libpthread.so.0 (0x00007ff6ace00000)
    libXext.so.6 => /usr/lib64/libXext.so.6 (0x00007ff6acbe8000)
    libc.so.6 => /lib64/libc.so.6 (0x00007ff6ac838000)
    libdl.so.2 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libdl.so.2 (0x00007ff6ac630000)
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x00007ff6ad9b8000)
```

Looks good to me - going to have a look at whether it Actually Works.
