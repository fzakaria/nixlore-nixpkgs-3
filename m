From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building xhyve on OS X
Date: Tue, 30 Jun 2015 09:31:43 +0000
Message-ID: <8572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8572
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to package xhyve on OS X, but it fails to build via nix while things work fine using the system toolchain. Any hints? Here's my branch: https://github.com/NixOS/nixpkgs/compare/master...aflatter:xhyve
```
installing ‘xhyve-0.1.0’
these derivations will be built:
  /nix/store/jfqsrk6wj9cbnf3am2bcj5yaz3bcfjk1-xhyve-0.1.0.drv
building path(s) ‘/nix/store/7d2b0fvrmq6fzh7xjm9ycj6gfi9handw-xhyve-0.1.0’
unpacking sources
unpacking source archive /nix/store/0jqydcnimdmpi901wryrz86calmh9zx1-v0.1.0.tar.gz
source root is xhyve-0.1.0
patching sources
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/sl3scf6za8b9bpr4ynfkfh6sqn3rcdvl-bash-4.3-p33/bin/bash
cc src/vmm/x86.c
cc src/vmm/vmm.c
cc src/vmm/vmm_host.c
cc src/vmm/vmm_mem.c
In file included from src/vmm/vmm_mem.c:32:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h:15:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:26:14: error:
      signed shift result (0xF8000000) sets the sign bit of the shift expression's type ('int') and becomes negative [-Werror,-Wshift-sign-overflow]
        HV_ERROR                = err_common_hypervisor | 0x01, /* (0xfae94001) */
                                  ^~~~~~~~~~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:18:32: note:
      expanded from macro 'err_common_hypervisor'
#define err_common_hypervisor (err_local | err_sub_hypervisor)
                               ^~~~~~~~~
In file included from src/vmm/vmm_mem.c:32:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h:15:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:11:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/mach/error.h:102:20: note: expanded from
      macro 'err_local'
#define err_local               err_system(0x3e)        /* user defined errors */
                                ^~~~~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/mach/error.h:83:35: note: expanded from
      macro 'err_system'
#define err_system(x)           (((x)&0x3f)<<26)
                                 ~~~~~~~~~~^ ~~
In file included from src/vmm/vmm_mem.c:32:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h:15:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:27:14: error:
      signed shift result (0xF8000000) sets the sign bit of the shift expression's type ('int') and becomes negative [-Werror,-Wshift-sign-overflow]
        HV_BUSY                 = err_common_hypervisor | 0x02, /* (0xfae94002) */
                                  ^~~~~~~~~~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:18:32: note:
      expanded from macro 'err_common_hypervisor'
#define err_common_hypervisor (err_local | err_sub_hypervisor)
                               ^~~~~~~~~
In file included from src/vmm/vmm_mem.c:32:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h:15:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:11:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/mach/error.h:102:20: note: expanded from
      macro 'err_local'
#define err_local               err_system(0x3e)        /* user defined errors */
                                ^~~~~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/mach/error.h:83:35: note: expanded from
      macro 'err_system'
#define err_system(x)           (((x)&0x3f)<<26)
                                 ~~~~~~~~~~^ ~~
In file included from src/vmm/vmm_mem.c:32:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h:15:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:28:20: error:
      signed shift result (0xF8000000) sets the sign bit of the shift expression's type ('int') and becomes negative [-Werror,-Wshift-sign-overflow]
        HV_BAD_ARGUMENT = err_common_hypervisor | 0x03, /* (0xfae94003) */
                          ^~~~~~~~~~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:18:32: note:
      expanded from macro 'err_common_hypervisor'
#define err_common_hypervisor (err_local | err_sub_hypervisor)
                               ^~~~~~~~~
In file included from src/vmm/vmm_mem.c:32:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h:15:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:11:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/mach/error.h:102:20: note: expanded from
      macro 'err_local'
#define err_local               err_system(0x3e)        /* user defined errors */
                                ^~~~~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/mach/error.h:83:35: note: expanded from
      macro 'err_system'
#define err_system(x)           (((x)&0x3f)<<26)
                                 ~~~~~~~~~~^ ~~
In file included from src/vmm/vmm_mem.c:32:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h:15:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:29:20: error:
      signed shift result (0xF8000000) sets the sign bit of the shift expression's type ('int') and becomes negative [-Werror,-Wshift-sign-overflow]
        HV_NO_RESOURCES = err_common_hypervisor | 0x05, /* (0xfae94005) */
                          ^~~~~~~~~~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:18:32: note:
      expanded from macro 'err_common_hypervisor'
#define err_common_hypervisor (err_local | err_sub_hypervisor)
                               ^~~~~~~~~
In file included from src/vmm/vmm_mem.c:32:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h:15:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:11:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/mach/error.h:102:20: note: expanded from
      macro 'err_local'
#define err_local               err_system(0x3e)        /* user defined errors */
                                ^~~~~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/mach/error.h:83:35: note: expanded from
      macro 'err_system'
#define err_system(x)           (((x)&0x3f)<<26)
                                 ~~~~~~~~~~^ ~~
In file included from src/vmm/vmm_mem.c:32:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h:15:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:30:17: error:
      signed shift result (0xF8000000) sets the sign bit of the shift expression's type ('int') and becomes negative [-Werror,-Wshift-sign-overflow]
        HV_NO_DEVICE    = err_common_hypervisor | 0x06, /* (0xfae94006) */
                          ^~~~~~~~~~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:18:32: note:
      expanded from macro 'err_common_hypervisor'
#define err_common_hypervisor (err_local | err_sub_hypervisor)
                               ^~~~~~~~~
In file included from src/vmm/vmm_mem.c:32:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h:15:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:11:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/mach/error.h:102:20: note: expanded from
      macro 'err_local'
#define err_local               err_system(0x3e)        /* user defined errors */
                                ^~~~~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/mach/error.h:83:35: note: expanded from
      macro 'err_system'
#define err_system(x)           (((x)&0x3f)<<26)
                                 ~~~~~~~~~~^ ~~
In file included from src/vmm/vmm_mem.c:32:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h:15:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:31:19: error:
      signed shift result (0xF8000000) sets the sign bit of the shift expression's type ('int') and becomes negative [-Werror,-Wshift-sign-overflow]
        HV_UNSUPPORTED  = err_common_hypervisor | 0x0f  /* (0xfae9400f) */
                          ^~~~~~~~~~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:18:32: note:
      expanded from macro 'err_common_hypervisor'
#define err_common_hypervisor (err_local | err_sub_hypervisor)
                               ^~~~~~~~~
In file included from src/vmm/vmm_mem.c:32:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv.h:15:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_error.h:11:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/mach/error.h:102:20: note: expanded from
      macro 'err_local'
#define err_local               err_system(0x3e)        /* user defined errors */
                                ^~~~~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/mach/error.h:83:35: note: expanded from
      macro 'err_system'
#define err_system(x)           (((x)&0x3f)<<26)
                                 ~~~~~~~~~~^ ~~
In file included from src/vmm/vmm_mem.c:33:
In file included from /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_vmx.h:16:
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h:170:2: error:
      ISO C restricts enumerator values to range of 'int' (36028797018963968 is too large) [-Werror,-Wpedantic]
        VMX_BASIC_TRUE_CTLS                                     = (1ull << 55)
        ^                                                         ~~~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h:200:2: error:
      ISO C restricts enumerator values to range of 'int' (2147483648 is too large) [-Werror,-Wpedantic]
        CPU_BASED_SECONDARY_CTLS                        = (1u << 31),
        ^                                                 ~~~~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks/Hypervisor.framework/Headers/hv_arch_vmx.h:312:2: error:
      ISO C restricts enumerator values to range of 'int' (2147483648 is too large) [-Werror,-Wpedantic]
        IRQ_INFO_VALID                                          = (1u << 31)
        ^                                                         ~~~~~~~~~~
9 errors generated.
Makefile:88: recipe for target 'build/vmm/vmm_mem.o' failed
make: *** [build/vmm/vmm_mem.o] Error 1
builder for ‘/nix/store/jfqsrk6wj9cbnf3am2bcj5yaz3bcfjk1-xhyve-0.1.0.drv’ failed with exit code 2
error: build of ‘/nix/store/jfqsrk6wj9cbnf3am2bcj5yaz3bcfjk1-xhyve-0.1.0.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8572
