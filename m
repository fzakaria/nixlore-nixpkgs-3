From: "yotann" <yotann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA/Xorg segfaults with hardened profile
Date: Wed, 12 Jun 2019 17:01:53 +0000
Message-ID: <61489.c501366032@nixpkgs.nixlore.dev>
In-Reply-To: <61489@nixpkgs.nixlore.dev>
References: <61489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61489#issuecomment-501366032
X-GitHub-Login: yotann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I got the same crash with the open-source radeon driver. I solved it by changing `environment.memoryAllocator.provider`. The problem seems to be in `xf86AllocateEntityPrivateIndex`:

```
(EE) Backtrace:
(EE) 0: /nix/store/.../bin/X (OsSigHandler+0x29) [0x59aef9]
(EE) 1: /nix/store/.../lib/libpthread.so.0 (funlockfile+0x50) [0x7f4f176368af]
(EE) 2: /nix/store/.../lib/libc.so.6 (__memmove_avx_unaligned_erms+0x211) [0x7f4f175bebf1]
(EE) 3: /nix/store/.../lib/libhardened_malloc.so (realloc+0x35d) [0x7f4f17cb470d]
(EE) 4: /nix/store/.../bin/X (XNFreallocarray+0x9) [0x59dba9]
(EE) 5: /nix/store/.../bin/X (xf86AllocateEntityPrivateIndex+0x58) [0x4759a8]
(EE) 6: /nix/store/.../lib/xorg/modules/drivers/radeon_drv.so (radeon_platform_probe+0x185) [0x75f31c6fbe85]
(EE) 7: /nix/store/.../bin/X (doPlatformProbe+0x194) [0x49b3b4]
(EE) 8: /nix/store/.../bin/X (probeSingleDevice+0x9a) [0x49b4aa]
(EE) 9: /nix/store/.../bin/X (xf86platformProbeDev+0x18d) [0x49be8d]
(EE) 10: /nix/store/.../bin/X (xf86CallDriverProbe+0xa5) [0x474be5]
(EE) 11: /nix/store/.../bin/X (xf86BusConfig+0x45) [0x475505]
(EE) 12: /nix/store/.../bin/X (InitOutput+0x944) [0x482e04]
(EE) 13: /nix/store/.../bin/X (dix_main+0x18f) [0x4461ff]
(EE) 14: /nix/store/.../lib/libc.so.6 (__libc_start_main+0xee) [0x7f4f1748eb8e]
(EE) 15: /nix/store/.../bin/X (_start+0x2a) [0x43010a]
(EE) 
(EE) Segmentation fault at address 0x75ffd0c12890
```
