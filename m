From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Sat, 16 Jul 2016 17:12:14 +0000
Message-ID: <14404.c233140584@nixpkgs.nixlore.dev>
In-Reply-To: <14404@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#issuecomment-233140584
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I rebased against master, I got:
```
[ 31%] Building CXX object glslang/CMakeFiles/glslang.dir/MachineIndependent/intermOut.cpp.o
/tmp/nix-build-glslang-2016-04-01.drv-0/glslang-a42533eca127aae1f5b4ee5e3fae357af0867ae1-src/glslang/MachineIndependent/intermOut.cpp: In function 'bool {anonymous}::is_positive_infinity(double)':
/tmp/nix-build-glslang-2016-04-01.drv-0/glslang-a42533eca127aae1f5b4ee5e3fae357af0867ae1-src/glslang/MachineIndependent/intermOut.cpp:52:10: error: '__builtin_isinf_sign' is not a member of 'std'
   return std::isinf(x) && (x >= 0);
          ^
/tmp/nix-build-glslang-2016-04-01.drv-0/glslang-a42533eca127aae1f5b4ee5e3fae357af0867ae1-src/glslang/MachineIndependent/intermOut.cpp:52:10: note: suggested alternative:
<built-in>: note:   '__builtin_isinf_sign'
make[2]: *** [glslang/CMakeFiles/glslang.dir/build.make:375: glslang/CMakeFiles/glslang.dir/MachineIndependent/intermOut.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:106: glslang/CMakeFiles/glslang.dir/all] Error 2
make: *** [Makefile:139: all] Error 2
builder for ‘/nix/store/s3znrjvaz7q6m1pbcfnxxzqm57pbflf3-glslang-2016-04-01.drv’ failed with exit code 2
error: build of ‘/nix/store/s3znrjvaz7q6m1pbcfnxxzqm57pbflf3-glslang-2016-04-01.drv’ failed
```
If I don't rebase, glslang and vulkan-info build okay... but:
```
$  ./result/bin/vulkaninfo 
===========
VULKAN INFO
===========

Vulkan API Version: 1.0.7

Cannot create Vulkan instance.
/tmp/nix-build-vulkan-loader-1.0.7.0.drv-0/Vulkan-LoaderAndValidationLayers-cd99e567ae76ae6a6900b80b2c8f6031a194003a-src/demos/vulkaninfo.c:633: failed with VK_ERROR_INCOMPATIBLE_DRIVER
```
---

Reviewed 4 of 4 files at r1.
Review status: all files reviewed at latest revision, all discussions resolved.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/14404#-:-KMoe_xzUb1sUmI-LeBM:534357903)_
