From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy390 fails to build with linux_latest
Date: Sun, 08 Mar 2020 14:00:40 +0000
Message-ID: <65219.c596208796@nixpkgs.nixlore.dev>
In-Reply-To: <65219@nixpkgs.nixlore.dev>
References: <65219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65219#issuecomment-596208796
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get compile errors on linux 5.4.24:
```
/build/kernel/common/inc/nv-linux.h:1799:6: error: "NV_BUILD_MODULE_INSTANCES" is not defined, evaluates to 0 [-Werror=undef]
 #if (NV_BUILD_MODULE_INSTANCES != 0)
      ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia/nv-frontend.c:39:6: error: "NV_BUILD_MODULE_INSTANCES" is not defined, evaluates to 0 [-Werror=undef]
 #if (NV_BUILD_MODULE_INSTANCES != 0)
      ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia/nv-frontend.c: In function 'nv_init_module':
/build/kernel/nvidia/nv-frontend.c:349:6: error: "NV_BUILD_MODULE_INSTANCES" is not defined, evaluates to 0 [-Werror=undef]
 #if (NV_BUILD_MODULE_INSTANCES != 0)
      ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia/nv-frontend.c: In function 'nv_exit_module':
/build/kernel/nvidia/nv-frontend.c:364:6: error: "NV_BUILD_MODULE_INSTANCES" is not defined, evaluates to 0 [-Werror=undef]
 #if (NV_BUILD_MODULE_INSTANCES != 0)
      ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/kernel/nvidia/nv.c:13:
/build/kernel/common/inc/nv-linux.h:1799:6: error: "NV_BUILD_MODULE_INSTANCES" is not defined, evaluates to 0 [-Werror=undef]
 #if (NV_BUILD_MODULE_INSTANCES != 0)
      ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/kernel/nvidia/nv-gpu-numa.c:24:
/build/kernel/common/inc/nv-linux.h:1799:6: error: "NV_BUILD_MODULE_INSTANCES" is not defined, evaluates to 0 [-Werror=undef]
 #if (NV_BUILD_MODULE_INSTANCES != 0)
      ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia/nv.c:44:6: error: "NV_BUILD_MODULE_INSTANCES" is not defined, evaluates to 0 [-Werror=undef]
 #if (NV_BUILD_MODULE_INSTANCES != 0)
      ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia/nv.c: In function 'nvidia_init_module':
/build/kernel/nvidia/nv.c:941:6: error: "NV_BUILD_MODULE_INSTANCES" is not defined, evaluates to 0 [-Werror=undef]
 #if (NV_BUILD_MODULE_INSTANCES != 0)
      ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia/nv.c: At top level:
/build/kernel/nvidia/nv.c:1221:6: error: "NV_BUILD_MODULE_INSTANCES" is not defined, evaluates to 0 [-Werror=undef]
 #if (NV_BUILD_MODULE_INSTANCES != 0)
      ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: some warnings being treated as errors
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/mh023yhf54qzplbq2bqhx4s4lv11afzr-linux-5.4.24-dev/lib/modules/5.4.24/source/scripts/Makefile.build:266: /build/kernel/nvidia/nv-frontend.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/mh023yhf54qzplbq2bqhx4s4lv11afzr-linux-5.4.24-dev/lib/modules/5.4.24/source/scripts/Makefile.build:266: /build/kernel/nvidia/nv-gpu-numa.o] Error 1
In file included from /build/kernel/nvidia/nv-instance.c:13:
/build/kernel/common/inc/nv-linux.h:1799:6: error: "NV_BUILD_MODULE_INSTANCES" is not defined, evaluates to 0 [-Werror=undef]
 #if (NV_BUILD_MODULE_INSTANCES != 0)
```
