From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpp_ethereum: init at 1.2.9
Date: Fri, 01 Jul 2016 17:37:49 +0000
Message-ID: <16600.c230005804@nixpkgs.nixlore.dev>
In-Reply-To: <16600@nixpkgs.nixlore.dev>
References: <16600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16600#issuecomment-230005804
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OpenCL part is now made optional. One may enable the GPU support with one of the parameters: `withCUDA`, `withAMD`, or `withBeignet`. In case of CUDA, one should also provide the package `nvidia_x11` from `linuxPackages`. The header files are taken from `opencl-headers` in all three cases. 

In principle, one may use the header files from `{cudatoolkit75}/include` and `${beignet}/include` for CUDA and Beignet, respectively, but it is quite strange that files from `${amdappsdk}/include` are not compatible with its own toolkit ending up in a compilation error, so one has to use `opencl-headers` in this case.

The package can be built with GUI support if one takes the most recent pull request for `qtwebengine`, but it might be necessary to setup the Qt environment for the run-time properly. It is best to keep GUI disabled by default.

If `EVMJIT` is enabled, then to avoid a compilation error `llvm` should come from `llvmPackages_38`, and not from `llvmPackages`.
