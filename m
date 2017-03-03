From: "ninegua" <ninegua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Fri, 03 Mar 2017 03:43:22 +0000
Message-ID: <22241.c283857347@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-283857347
X-GitHub-Login: ninegua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the build process is broken in both the latest nixos and nixpkgs unstable channel. Here is what I got:
```
building path(s) ‘/nix/store/kvd6j2vbnx36dvk7hxq1mxv8n0qxci1f-amdgpu-pro-16.60-379184.tar.xz’
 85 47.9M   85 40.8M    0     0  2879k      0  0:00:17  0:00:14  0:00:03 4727k
trying https://www2.ati.com/drivers/linux/ubuntu/amdgpu-pro-16.60-379184.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 47.9M  100 47.9M    0     0  3004k      0  0:00:16  0:00:16 --:--:-- 4903k

fetching path ‘/nix/store/h2kvglvlj17ih6spjw7ay9l3m9l8nkgp-linux-4.10.1-dev’...
  6  115M    6 7206k    0     0  4018k      0  0:00:29  0:00:01  0:00:28 4073k
*** Downloading ‘https://cache.nixos.org/nar/1crw3610bf0jcrqxn15aqqfp3pxp0y7hng8xirwn6cjjcak9ys77.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/h2kvglvlj17ih6spjw7ay9l3m9l8nkgp-linux-4.10.1-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 12.3M  100 12.3M    0     0  2190k      0  0:00:05  0:00:05 --:--:-- 2535k

100  115M  100  115M    0     0  6279k      0  0:00:18  0:00:18 --:--:-- 7269k
building path(s) ‘/nix/store/pca8ak053rzpb6rfzyncwrvim77msj53-amdgpu-pro-16.60-4.10.1’
unpacking sources
unpacking source archive /nix/store/kvd6j2vbnx36dvk7hxq1mxv8n0qxci1f-amdgpu-pro-16.60-379184.tar.xz
source root is amdgpu-pro-16.60-379184
../amdgpu-pro-dkms_16.60-379184_all.deb
...
/tmp/nix-build-amdgpu-pro-16.60-4.10.1.drv-0/amdgpu-pro-16.60-379184/root
configuring
no configure script, doing nothing
building
/tmp/nix-build-amdgpu-pro-16.60-4.10.1.drv-0/amdgpu-pro-16.60-379184/root/usr/src/amdgpu-pro-16.60-379184 /tmp/nix-build-amdgpu-pro-16.60-4.10.1.drv-0/amdgpu-pro-16.60-379184/root
patching script interpreter paths in pre-build.sh
pre-build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/010yd8jls8w4vcnql4zhjbnyp2yay5pl-bash-4.4-p5/bin/bash"
/tmp/nix-build-amdgpu-pro-16.60-4.10.1.drv-0/amdgpu-pro-16.60-379184/root
make flags: SHELL=/nix/store/010yd8jls8w4vcnql4zhjbnyp2yay5pl-bash-4.4-p5/bin/bash -C /nix/store/h2kvglvlj17ih6spjw7ay9l3m9l8nkgp-linux-4.10.1-dev/lib/modules/4.10.1/build modules M=/tmp/nix-build-amdgpu-pro-16.60-4.10.1.drv-0/amdgpu-pro-16.60-379184/root/usr/src/amdgpu-pro-16.60-379184   
make: Entering directory '/nix/store/h2kvglvlj17ih6spjw7ay9l3m9l8nkgp-linux-4.10.1-dev/lib/modules/4.10.1/build'
  CC [M]  /tmp/nix-build-amdgpu-pro-16.60-4.10.1.drv-0/amdgpu-pro-16.60-379184/root/usr/src/amdgpu-pro-16.60-379184/amd/amdgpu/amdgpu_drv.o
In file included from /tmp/nix-build-amdgpu-pro-16.60-4.10.1.drv-0/amdgpu-pro-16.60-379184/root/usr/src/amdgpu-pro-16.60-379184/amd/amdgpu/../backport/include/kcl/kcl_amdgpu.h:5:0,
                 from /tmp/nix-build-amdgpu-pro-16.60-4.10.1.drv-0/amdgpu-pro-16.60-379184/root/usr/src/amdgpu-pro-16.60-379184/amd/amdgpu/../backport/backport.h:5,
                 from <command-line>:0:
/tmp/nix-build-amdgpu-pro-16.60-4.10.1.drv-0/amdgpu-pro-16.60-379184/root/usr/src/amdgpu-pro-16.60-379184/amd/amdgpu/amdgpu.h:37:25: fatal error: linux/fence.h: No such file or directory
compilation terminated.
make[4]: *** [/nix/store/h2kvglvlj17ih6spjw7ay9l3m9l8nkgp-linux-4.10.1-dev/lib/modules/4.10.1/source/scripts/Makefile.build:295: /tmp/nix-build-amdgpu-pro-16.60-4.10.1.drv-0/amdgpu-pro-16.60-379184/root/usr/src/amdgpu-pro-16.60-379184/amd/amdgpu/amdgpu_drv.o] Error 1
make[3]: *** [/nix/store/h2kvglvlj17ih6spjw7ay9l3m9l8nkgp-linux-4.10.1-dev/lib/modules/4.10.1/source/scripts/Makefile.build:553: /tmp/nix-build-amdgpu-pro-16.60-4.10.1.drv-0/amdgpu-pro-16.60-379184/root/usr/src/amdgpu-pro-16.60-379184/amd/amdgpu] Error 2
make[2]: *** [/nix/store/h2kvglvlj17ih6spjw7ay9l3m9l8nkgp-linux-4.10.1-dev/lib/modules/4.10.1/source/Makefile:1490: _module_/tmp/nix-build-amdgpu-pro-16.60-4.10.1.drv-0/amdgpu-pro-16.60-379184/root/usr/src/amdgpu-pro-16.60-379184] Error 2
make[1]: *** [Makefile:150: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
make: Leaving directory '/nix/store/h2kvglvlj17ih6spjw7ay9l3m9l8nkgp-linux-4.10.1-dev/lib/modules/4.10.1/build'
builder for ‘/nix/store/c0kjivx1m7zq1kshis90kwkc3nvd7xks-amdgpu-pro-16.60-4.10.1.drv’ failed with exit code 2
error: build of ‘/nix/store/c0kjivx1m7zq1kshis90kwkc3nvd7xks-amdgpu-pro-16.60-4.10.1.drv’ failed
```
Any idea on how to fix this?
