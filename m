From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'features.h' file not found
Date: Tue, 14 Apr 2020 00:23:35 +0000
Message-ID: <85188.c613160435@nixpkgs.nixlore.dev>
In-Reply-To: <85188@nixpkgs.nixlore.dev>
References: <85188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85188#issuecomment-613160435
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source for the glibc include / link argument being passed to the cc wrapper in nixos is https://github.com/NixOS/nixpkgs/blob/ec9cf578e56ff7c3045878f86506338b0112777d/pkgs/build-support/cc-wrapper/default.nix#L254 , which I found by looking for `-idirafter` from

```
$ NIX_DEBUG=1 clang -v -fsyntax-only wat.c                                                                                                                                                     HARDENING: disabled flags: pie                                                                                                                                                                                                                                                 HARDENING: Is active (not completely disabled with "all" flag)                                                                                                                                                                                                                 HARDENING: enabling fortify                                                                                                                                                                                                                                                    HARDENING: enabling stackprotector           
HARDENING: enabling strictoverflow                                                                                                     
HARDENING: enabling format                                                                                                             
HARDENING: enabling pic                                                                                                                
extra flags before to /nix/store/hkb0hmxmgkq27p6akzr1fjsnjma3xii5-clang-10.0.0/bin/clang:
  -O2                             
  -D_FORTIFY_SOURCE=2                                                                                                                  
  -fstack-protector-strong                                                                                                             
  --param                                                                                                                              
  ssp-buffer-size=4
  -fno-strict-overflow
  -Wformat                                                                                                                             
  -Wformat-security
  -Werror=format-security                                                                                                              
  -fPIC                                                                                                                                                                                                                                                                        
  -Wl\,-dynamic-linker                                                                                                                                                                                                                                                         
  -Wl\,/nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/ld-linux-x86-64.so.2                                                                                                                                                                                         
original flags to /nix/store/hkb0hmxmgkq27p6akzr1fjsnjma3xii5-clang-10.0.0/bin/clang:                                                                                                                                                                                          
  -v                                                                                                                                                                                                                                                                           
  -fsyntax-only                                                                                                                                                                                                                                                                
  wat.c
extra flags after to /nix/store/hkb0hmxmgkq27p6akzr1fjsnjma3xii5-clang-10.0.0/bin/clang:    
  -B/nix/store/bwnavb2jpbxz3nzkqa7pjjflfb4261hr-clang-10.0.0-lib/lib                                                                                                                                                                                                           
  -resource-dir=/nix/store/rcrqz4bljk7amm97jj8hpri6kv2808z8-clang-wrapper-10.0.0/resource-root                                                                                                                                                                                 
  --gcc-toolchain=/nix/store/36528w3sswq1sl8nl3krpbmysyazn7wx-gcc-9.3.0                                                                                                                                                                                                        
  -B/nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib/                                                                                                                                                                                                                
  -idirafter                                                                                                                                                                                                                                                                   
  /nix/store/wy7r2ff0x939dkg13bn23s287y5w6mgn-glibc-2.30-dev/include                                                                                                                                                                                                           
  -B/nix/store/rcrqz4bljk7amm97jj8hpri6kv2808z8-clang-wrapper-10.0.0/bin/
  -isystem                                                                                                                             
  /nix/store/hy4zg00zqcgh6hqa85lkn9vxcc3a14q9-compiler-rt-10.0.0-dev/include                                                                                                                                                                                                   
  -isystem                                                                                                                                                                                                                                                                     
  /nix/store/hy4zg00zqcgh6hqa85lkn9vxcc3a14q9-compiler-rt-10.0.0-dev/include                                                                                                                                                                                                   
  -isystem                                                                                                                                                                                                                                                                     
  /nix/store/hy4zg00zqcgh6hqa85lkn9vxcc3a14q9-compiler-rt-10.0.0-dev/include                                                                                                                                                                                                   
  -Wl\,-rpath                                                                                                                                                                                                                                                                  
  -Wl\,/nix/store/i4ppq3zn0hy0qxc35d86jjg6map8hf77-shell/lib64
  -Wl\,-rpath                                                                                                                          
  -Wl\,/nix/store/i4ppq3zn0hy0qxc35d86jjg6map8hf77-shell/lib                                                                                                                                                                                                                   
  -L/nix/store/an6bdv4phxsz14q2sk57iscl2dc7bnj1-glibc-2.30/lib
  -L/nix/store/bwnavb2jpbxz3nzkqa7pjjflfb4261hr-clang-10.0.0-lib/lib                          
clang version 10.0.0                                                                                                                   
Target: x86_64-unknown-linux-gnu
Thread model: posix
[...snip...]
```
