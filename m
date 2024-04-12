From: "diptorupd" <diptorupd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request intel oneapi
Date: Fri, 12 Apr 2024 06:54:49 +0000
Message-ID: <74148.c2051106386@nixpkgs.nixlore.dev>
In-Reply-To: <74148@nixpkgs.nixlore.dev>
References: <74148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-2051106386
X-GitHub-Login: diptorupd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But to support intel arc gpus you would need the proprietary version right ?

@MordragT  I do not think so. There are two aspects for device support: 

1. The compiler should support the device as a code-generation target. The ARC devices are listed as supported targets here: https://intel.github.io/llvm-docs/UsersManual.html.

> * intel_gpu_acm_g12, intel_gpu_dg2_g12 - Alchemist G12 Intel graphics architecture
> * intel_gpu_acm_g11, intel_gpu_dg2_g11 - Alchemist G11 Intel graphics architecture
> * intel_gpu_acm_g10, intel_gpu_dg2_g10 - Alchemist G10 Intel graphics architecture

2. At the level of dpcpp, supported device means that the compiler is able to generate a kernel in the device-specific intermediate representation (IR) format. In our case, it is the SPIR-V format. The compilation from the IR to the actual binary executable happens in the device driver that is called by the compiler runtime. For the ARC devices, the compilation happens using the Intel Graphics Compiler (igc) JIT compiler that is invoked by the Level Zero driver. Any recent Intel compute runtime release will have support for ARC (previously known as DG2) you can refer to the device compatibility matrix here: https://github.com/intel/compute-runtime/releases

Based on this, specifically for ARC gpus the open source compiler should work provided both compiler and compute runtime packages have support for them. I normally do not work on these GPUs myself, but will confirm once I get in to work and access one of our lab systems.

But, you are right in general there can be devices that are not supported in the open source compiler stack.

I also looked at your recipes (?) (sorry coming from conda world), it will also need an extra step for `libsycl` or `dpcpp-cpp-rt` if the tool chain has to support the SYCL language. If it is of any use, here is how we package the proprietary compiler and its runtime for the Python conda package manager for the `conda-forge` channel: https://github.com/conda-forge/intel-compiler-repack-feedstock.
