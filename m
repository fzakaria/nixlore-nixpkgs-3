From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: 12.0.0 -> 12.1.0
Date: Mon, 06 Apr 2020 02:44:12 +0000
Message-ID: <83677.c609537577@nixpkgs.nixlore.dev>
In-Reply-To: <83677@nixpkgs.nixlore.dev>
References: <83677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83677#issuecomment-609537577
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like `$out/libexec/Mathematica/SystemFiles/Links/SecureShellLink/LibraryResources/Linux-x86-64/libSecureShellLink.so` isn't able to find `libcrypto` or `libssl` libraries, which breaks `RemoteConnect` (among other things): https://mathematica.stackexchange.com/questions/218633/remoteconnect-yields-missing-library-error

I just checked the build, the dependency to `libssl.so.1.1` is satisfied:

```
$ ldd /nix/store/lxj1kar7gfjs2c1s2526yi3xv34242k5-mathematica-12.1.0/libexec/Mathematica/SystemFiles/Links/SecureShellLink/LibraryResources/Linux-x86-64/libSecureShellLink.so
        linux-vdso.so.1 (0x00007ffecd72f000)
        libssl.so.1.1 => /nix/store/2lygwhmhagpi7k6pxnw8wimh6aiih5z2-openssl-1.1.1d/lib/libssl.so.1.1 (0x00007f75cd7cd000)          
        libcrypto.so.1.1 => /nix/store/2lygwhmhagpi7k6pxnw8wimh6aiih5z2-openssl-1.1.1d/lib/libcrypto.so.1.1 (0x00007f75cd4e7000)    
        libssh2.so.1 => /nix/store/79d388z83s2ggajk86ky01x894q17w1d-libssh2-1.9.0/lib/libssh2.so.1 (0x00007f75cd4a7000)             
        libstdc++.so.6 => /nix/store/lzyjivyzrp6agilxhgh0h40pwwg18agy-gcc-9.2.0-lib/lib/libstdc++.so.6 (0x00007f75cd2c7000)         
        libm.so.6 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libm.so.6 (0x00007f75cd187000)                      
        libgcc_s.so.1 => /nix/store/lzyjivyzrp6agilxhgh0h40pwwg18agy-gcc-9.2.0-lib/lib/libgcc_s.so.1 (0x00007f75cd16b000)           
        libc.so.6 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libc.so.6 (0x00007f75ccfac000)                      
        /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f75cdaa8000)                      
        libdl.so.2 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libdl.so.2 (0x00007f75ccfa7000)                    
        libpthread.so.0 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libpthread.so.0 (0x00007f75ccf86000)          
        libz.so.1 => /nix/store/fgi7xhmh3hs2v5pzq2k8r4kw22h9yy9g-zlib-1.2.11/lib/libz.so.1 (0x00007f75ccf69000)
```

Could you provide the steps to reproduce your issue, preferably in a newly opened issue?
