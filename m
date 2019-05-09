From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nividia Drivers with Linux 5.1 are broken
Date: Thu, 09 May 2019 12:16:56 +0000
Message-ID: <61165.c490879031@nixpkgs.nixlore.dev>
In-Reply-To: <61165@nixpkgs.nixlore.dev>
References: <61165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61165#issuecomment-490879031
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the tail end of the build where it errors:
```
  CC [M]  /build/kernel/nvidia-uvm/uvm8_gpu_isr.o
  CC [M]  /build/kernel/nvidia-uvm/uvm8_procfs.o
  CC [M]  /build/kernel/nvidia-uvm/uvm8_va_space.o
  CC [M]  /build/kernel/nvidia-uvm/uvm8_va_space_mm.o
/build/kernel/nvidia-uvm/uvm8.c:187:14: error: initialization from incompatible pointer type [-Werror=incompatible-pointer-types]
     .fault = uvm_vm_fault_sigbus_wrapper
              ^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-uvm/uvm8.c:187:14: note: (near initialization for 'uvm_vm_ops_disabled.fault')
/build/kernel/nvidia-uvm/uvm8.c:525:21: error: initialization from incompatible pointer type [-Werror=incompatible-pointer-types]
     .fault        = uvm_vm_fault_wrapper,
                     ^~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-uvm/uvm8.c:525:21: note: (near initialization for 'uvm_vm_ops_managed.fault')
/build/kernel/nvidia-uvm/uvm8.c:526:21: error: initialization from incompatible pointer type [-Werror=incompatible-pointer-types]
     .page_mkwrite = uvm_vm_fault_wrapper,
                     ^~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-uvm/uvm8.c:526:21: note: (near initialization for 'uvm_vm_ops_managed.page_mkwrite')
/build/kernel/nvidia-uvm/uvm8.c:609:21: error: initialization from incompatible pointer type [-Werror=incompatible-pointer-types]
     .fault        = uvm_vm_fault_sigbus_wrapper,
                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-uvm/uvm8.c:609:21: note: (near initialization for 'uvm_vm_ops_semaphore_pool.fault')
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/pkkqci7dx8iribbxy113l0q0sgwirp3x-linux-5.1-dev/lib/modules/5.1.0/source/scripts/Makefile.build:276: /build/kernel/nvidia-uvm/uvm8.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/pkkqci7dx8iribbxy113l0q0sgwirp3x-linux-5.1-dev/lib/modules/5.1.0/source/Makefile:1571: _module_/build/kernel] Error 2
make[2]: Leaving directory '/nix/store/pkkqci7dx8iribbxy113l0q0sgwirp3x-linux-5.1-dev/lib/modules/5.1.0/build'
make[1]: *** [Makefile:169: sub-make] Error 2
make[1]: Leaving directory '/nix/store/pkkqci7dx8iribbxy113l0q0sgwirp3x-linux-5.1-dev/lib/modules/5.1.0/source'
make: *** [Makefile:79: modules] Error 2
builder for '/nix/store/aqhsq692zhyxjd53v1ddgiqd3qhnqbi2-nvidia-x11-418.56-5.1.drv' failed with exit code 2
cannot build derivation '/nix/store/95dyl3w9dbn1wk51dbyq6kchnvbvg7zi-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3a54ihp9jxl498p8frdrgz0g83n8x2np-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hjzp48gvd33whb6q971gfj663n18zvr7-linux-5.1-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a1p6nbizgvh3cg8az9cvh01ws3q5xmym-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/miw0i8rj5jcyzwrk28saqp3jjqgcam9i-nixos-system-nixos-workstation-19.09pre178846.7defc47944f.drv': 1 dependencies couldn't be built
error: build of '/nix/store/miw0i8rj5jcyzwrk28saqp3jjqgcam9i-nixos-system-nixos-workstation-19.09pre178846.7defc47944f.drv' failed
```
