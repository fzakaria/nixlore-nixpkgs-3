From: "gyroninja" <gyroninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opensubdiv fails to build with cudaSupport
Date: Sat, 21 Sep 2019 20:49:02 +0000
Message-ID: <69228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69228
X-GitHub-Login: gyroninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
[ 94%] [ 95%] [ 97%] Building NVCC (Device) object opensubdiv/CMakeFiles/osd_dynamic_gpu.dir/osd/./osd_dynamic_gpu_generated_cudaKernel.cu.o
Building NVCC (Device) object opensubdiv/CMakeFiles/osd_static_gpu.dir/osd/./osd_static_gpu_generated_cudaKernel.cu.o
Building NVCC (Device) object opensubdiv/CMakeFiles/osd_static_gpu.dir/osd/./osd_static_gpu_generated_cudaKernel.cu.o
Error copying file (if different) from "/build/source/build/opensubdiv/CMakeFiles/osd_static_gpu.dir/osd/osd_static_gpu_generated_cudaKernel.cu.o.depend.tmp" to "/build/source/build/opensubdiv/CMakeFiles/osd_static_gpu.dir/osd/osd_static_gpu_generated_cudaKernel.cu.o.depend".
CMake Error at osd_static_gpu_generated_cudaKernel.cu.o.cmake:231 (message):
  Error generating
  /build/source/build/opensubdiv/CMakeFiles/osd_static_gpu.dir/osd/./osd_static_gpu_generated_cudaKernel.cu.o


make[2]: *** [opensubdiv/CMakeFiles/osd_dynamic_gpu.dir/build.make:58: opensubdiv/CMakeFiles/osd_static_gpu.dir/osd/./osd_static_gpu_generated_cudaKernel.cu.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:168: opensubdiv/CMakeFiles/osd_dynamic_gpu.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
Scanning dependencies of target osd_static_gpu
[ 98%] Building CXX object opensubdiv/CMakeFiles/osd_static_gpu.dir/version.cpp.o
Linking CXX static library ../lib/libosdGPU.a
[ 98%] Built target osd_static_gpu
make: *** [Makefile:124: all] Error 2
builder for '/nix/store/pa0vwhmahdlc72yfv1h3vmkf251ib357-opensubdiv-3.4.0.drv' failed with exit code 2
```

This issue also prevents me from building blender with cudaSupport.
**To Reproduce**
Steps to reproduce the behavior:
1. Set cudaSupport to true
2. Install opensubdiv

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.71, NixOS, 19.09pre192418.e19054ab3cd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre193722.a7f002ac41d"`
 - channels(redacted): `"home-manager, redacted"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: opensubdiv blender
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69228
