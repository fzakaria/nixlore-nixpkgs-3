From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request intel oneapi
Date: Fri, 12 Apr 2024 05:36:15 +0000
Message-ID: <74148.c2051013293@nixpkgs.nixlore.dev>
In-Reply-To: <74148@nixpkgs.nixlore.dev>
References: <74148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-2051013293
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am an engineer at Intel and maintain the numba-dpex project, which is part of the larger oneAPI software stack. I right now have no understanding of Nix and how the packaging works, but wanted to provide few suggestions with respect to @arunoruto's question about numba-dpex.
> 
> Specific to [numba-dpex](https://github.com/IntelPython/numba-dpex) and [dpctl](https://pypi.org/project/dpctl/), at this point the whole of oneAPI is not needed. At runtime both numba-dpex and dpctl require the dpcpp compiler runtime and OpenCL/LevelZero drivers. To build from source, the `dpcpp` compiler is needed. Dpcpp is an LLVM-based compiler that implements the SYCL kernel programming language.
> 
> One detour that I can suggest is to build a standalone Nix package for the dpcpp compiler. It is even possible to use the open-source version of the Intel dpcpp compiler (https://github.com/intel/llvm/releases) instead of the proprietary version in oneAPI. The open-source version of the compiler can support Nvidia and AMD devices out of the box along with Intel devices.
> 
> Once there is a dpcpp compiler package, dpctl and numba-dpex can be built using it.
> 
> Edit: Tagging @oleksandr-pavlyk who maintains dpctl.

Thank you for the insights, I actually tried to package that some time ago https://github.com/MordragT/nixos/tree/master/pkgs/xpu-packages (I know weird name). But to support intel arc gpus you would need the proprietary version right ?
