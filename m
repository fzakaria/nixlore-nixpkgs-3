From: "SchrodingerZhu" <SchrodingerZhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia building failure for linux 5
Date: Fri, 08 Mar 2019 05:58:51 +0000
Message-ID: <57062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57062
X-GitHub-Login: SchrodingerZhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/build/kernel/nvidia/os-interface.c: In function 'os_get_current_time':
/build/kernel/nvidia/os-interface.c:432:5: error: implicit declaration of function 'do_gettimeofday'; did you mean 'efi_gettimeofday'? [-Werror=implicit-function-declaration]
     do_gettimeofday(&tm);
     ^~~~~~~~~~~~~~~
     efi_gettimeofday
  CC [M]  /build/kernel/nvidia/nv-kthread-q.o
  CC [M]  /build/kernel/nvidia/nv-kthread-q-selftest.o
  CC [M]  /build/kernel/nvidia/nv-memdbg.o
  CC [M]  /build/kernel/nvidia/nv-ibmnpu.o
  CC [M]  /build/kernel/nvidia/nv-report-err.o
  CC [M]  /build/kernel/nvidia/nv-rsync.o
  CC [M]  /build/kernel/nvidia/nv-msi.o
  CC [M]  /build/kernel/nvidia/nv_uvm_interface.o
  CC [M]  /build/kernel/nvidia/nvlink_linux.o
  CC [M]  /build/kernel/nvidia/linux_nvswitch.o
  CC [M]  /build/kernel/nvidia-uvm/uvm8_turing.o
  CC [M]  /build/kernel/nvidia-uvm/uvm8_turing_mmu.o
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/1zs02axvl269z99r1c3wc0mbvw2y2dj7-linux-5.0-rc8-dev/lib/modules/5.0.0-rc8/source/scripts/Makefile.build:277: /build/kernel/nvidia/os-interface.o] Error 1
make[3]: *** Waiting for unfinished jobs....
/build/kernel/nvidia/nvlink_linux.c: In function 'nvlink_sleep':
/build/kernel/nvidia/nvlink_linux.c:555:5: error: implicit declaration of function 'do_gettimeofday'; did you mean 'efi_gettimeofday'? [-Werror=implicit-function-declaration]
     do_gettimeofday(&tm_aux);
     ^~~~~~~~~~~~~~~
     efi_gettimeofday
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/1zs02axvl269z99r1c3wc0mbvw2y2dj7-linux-5.0-rc8-dev/lib/modules/5.0.0-rc8/source/scripts/Makefile.build:276: /build/kernel/nvidia/nvlink_linux.o] Error 1

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57062
