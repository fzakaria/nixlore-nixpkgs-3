From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia Driver fails to compile for linuxPackages_latest Linux Kernel 5.2.14
Date: Sat, 14 Sep 2019 15:06:34 +0000
Message-ID: <68801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68801
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If using in configuration.nix option for the lat6est kernel
boot.kernelPackages = pkgs.linuxPackages_latest;
with 
services.xserver.videoDrivers = [ "nvidia" ];

Getting error during nixos-rebuild switch --upgrade
```sh
  CC [M]  /build/kernel/nvidia-uvm/uvm8_rm_mem.o                                                                                                                        
  CC [M]  /build/kernel/nvidia-uvm/uvm8_channel.o                                                                                                                       
  CC [M]  /build/kernel/nvidia-uvm/uvm8_lock.o                                                                                                                          
  CC [M]  /build/kernel/nvidia-uvm/uvm8_hal.o                                                                                                                           
  CC [M]  /build/kernel/nvidia-uvm/uvm8_range_tree.o                                                                                                                    
  CC [M]  /build/kernel/nvidia-uvm/uvm8_range_allocator.o                                                                                                               
/build/kernel/nvidia-uvm/uvm8_tools.c:209:13: error: conflicting types for 'put_user_pages'                                                                             
 static void put_user_pages(struct page **pages, NvU64 page_count)                                                                                                      
             ^~~~~~~~~~~~~~                                                                                                                                             
In file included from /build/kernel/common/inc/nv-pgprot.h:17:0,                                                                                                        
                 from /build/kernel/common/inc/nv-linux.h:20,                                                                                                           
                 from /build/kernel/nvidia-uvm/uvm_linux.h:41,                                                                                                          
                 from /build/kernel/nvidia-uvm/uvm_common.h:48,                                                                                                         
                 from /build/kernel/nvidia-uvm/uvm8_tools.c:23:
/nix/store/v6fb7f7s3mgv8ckywmskblqvjc8al95i-linux-5.2.14-dev/lib/modules/5.2.14/source/include/linux/mm.h:1080:6: note: previous declaration of 'put_user_pages' was her
e
 void put_user_pages(struct page **pages, unsigned long npages);
      ^~~~~~~~~~~~~~
  CC [M]  /build/kernel/nvidia-uvm/uvm8_va_range.o
make[3]: *** [/nix/store/v6fb7f7s3mgv8ckywmskblqvjc8al95i-linux-5.2.14-dev/lib/modules/5.2.14/source/scripts/Makefile.build:279: /build/kernel/nvidia-uvm/uvm8_tools.o] 
Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/v6fb7f7s3mgv8ckywmskblqvjc8al95i-linux-5.2.14-dev/lib/modules/5.2.14/source/Makefile:1597: _module_/build/kernel] Error 2
make[2]: Leaving directory '/nix/store/v6fb7f7s3mgv8ckywmskblqvjc8al95i-linux-5.2.14-dev/lib/modules/5.2.14/build'
make[1]: *** [Makefile:179: sub-make] Error 2
make[1]: Leaving directory '/nix/store/v6fb7f7s3mgv8ckywmskblqvjc8al95i-linux-5.2.14-dev/lib/modules/5.2.14/source'
make: *** [Makefile:81: modules] Error 2
builder for '/nix/store/mmaw5xz56ii3532isa5snil0jxzlkrvl-nvidia-x11-418.74-5.2.14.drv' failed with exit code 2
cannot build derivation '/nix/store/yfpk28wigfppbbsy1abl7zpag7iq4421-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6hsm4rkghi9hxy07hkwdp4f2ci8b3gbx-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fl5xipl4rfijkj1l244qjp4vprhh71r6-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z1ylsxisys5p5rvi1nxfj0dm17cx4bb3-nixos-system-nixos-19.03.173491.48d2e27b746.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z1ylsxisys5p5rvi1nxfj0dm17cx4bb3-nixos-system-nixos-19.03.173491.48d2e27b746.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
1. in configuration.nix
```sh
boot.kernelPackages = pkgs.linuxPackages_latest;
services.xserver.videoDrivers = [ "nvidia" ];
```
2. run 
```sh
nixos-rebuild switch --upgrade
```

**Expected behavior**
Install and compile proprietary NVIDIA drivers
eenshots to help explain your problem.

**Additional context**
New Instalation

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.14, NixOS, 19.03.173491.48d2e27b746 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173491.48d2e27b746"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

**Note**
Issue is seems to be related to put_user_page is now being provided by the kernel and it conflicts with the existing one by NVIDIA drivers.
Potential fix is in the link below
https://garajau.com.br/2019/07/compiling-nvidia-418-on-kernel-52

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68801
