From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Thu, 17 Dec 2015 13:35:40 +0000
Message-ID: <11740.c165454704@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-165454704
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

```
$ ldd /run/opengl-driver/lib/dri/fglrx_dri.so
    linux-vdso.so.1 (0x00007ffe240e1000)
    libstdc++.so.6 => not found
    libpthread.so.0 => /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libpthread.so.0 (0x00007ffa6f4aa000)
    librt.so.1 => /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/librt.so.1 (0x00007ffa6f2a2000)
    libdl.so.2 => /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libdl.so.2 (0x00007ffa6f09e000)
    libm.so.6 => /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libm.so.6 (0x00007ffa6ed9b000)
    libgcc_s.so.1 => /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libgcc_s.so.1 (0x00007ffa6eb85000)
    libXext.so.6 => /run/opengl-driver/lib/libXext.so.6 (0x00007ffa6e973000)
    libX11.so.6 => not found
    libc.so.6 => /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libc.so.6 (0x00007ffa6e5d3000)
    /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x00007ffa71f27000)
    libX11.so.6 => /nix/store/cwzl5vyl3lqzilh4hklff0h8zh3c77w4-libX11-1.6.3/lib/libX11.so.6 (0x00007ffa6e296000)
    libxcb.so.1 => /nix/store/dfwj9b6vb2g65asg681yw2w8knpmlqq4-libxcb-1.11/lib/libxcb.so.1 (0x00007ffa6e078000)
    libXau.so.6 => /nix/store/p408ns8dn0cfi4z4fzd6f10b9pvlfhss-libXau-1.0.8/lib/libXau.so.6 (0x00007ffa6de75000)
    libXdmcp.so.6 => /nix/store/xm4jqqq9m2nb9mczvv02z1lsyj225kvf-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007ffa6dc70000)
```

@nathanielbaxter Thanks for pointing me to the driver package. That does seem like it would be more likely what needs to be updated.
