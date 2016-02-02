From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: make libLLVM.so instead of many .so files
Date: Tue, 02 Feb 2016 02:40:32 +0000
Message-ID: <12759.c178323540@nixpkgs.nixlore.dev>
In-Reply-To: <12759@nixpkgs.nixlore.dev>
References: <12759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12759#issuecomment-178323540
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I haven't tested this in the nixpkgs ecosystem, but I verified that these cmake options indeed produce the desired output of a single libLLVM.so whose dynamic dependencies include only system dependencies, like these:

```
    linux-vdso.so.1 (0x00007fff7b528000)
    librt.so.1 => /nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib/librt.so.1 (0x00007f7413fe8000)
    libdl.so.2 => /nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib/libdl.so.2 (0x00007f7413de3000)
    libpthread.so.0 => /nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib/libpthread.so.0 (0x00007f7413bc6000)
    libm.so.6 => /nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib/libm.so.6 (0x00007f74138c3000)
    libstdc++.so.6 => /nix/store/5idnvskkm4hky2fj335xfbqpfim3g9pd-gcc-4.9.3/lib/libstdc++.so.6 (0x00007f74135b7000)
    libgcc_s.so.1 => /nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib/libgcc_s.so.1 (0x00007f74133a1000)
    libc.so.6 => /nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib/libc.so.6 (0x00007f7413002000)
    /nix/store/n2wxp513rr00f6hr2dy0waqahns49dch-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x000055ca64c63000)
```

I'm currently building the package with my patch and will test if clang works successfully with these changes to the LLVM package.
