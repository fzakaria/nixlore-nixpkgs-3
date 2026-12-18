From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Fri, 18 Dec 2026 02:36:00 +0000
Message-ID: <563157.c7828229785@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-7828229785
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218023600.jcbiAQG83fkKnaOIkQjHsUhVple6Usfu5TZuugR9U34@z>

https://github.com/NixOS/nixpkgs/pull/598757 progresses. Follow up work:
- https://hydra.nixos.org/job/nixpkgs/unstable/rocmPackages_10.miopen.x86_64-linux miopen appears to be bigger than 10? GB limit for hydra
- run a 10.1 update and added llvm work to support llvm 24 base version on llvm 23
- run a 10.2 update on the 10.1 update (maybe same PR, different commits)
- https://github.com/NixOS/nixpkgs/pull/600067 -> requires a different change to work for /10, enable `rocshmem` for `rccl` 
- ollama update to allow building against 10 (ollama does not currently support 10 officially)
- torch/torchcodec update to allow working with 10
- vllm and related packages update to 10 support
  - https://github.com/NixOS/nixpkgs/pull/600068
  - https://github.com/NixOS/nixpkgs/pull/592609 (seems to make assumptions about flydsl being present)
- opensplat update to allow working with 10 
- `spirv` support via `spirv-llvm-translator` rocm fork
- test fixes for `hipblaslt`, `rocfft`, `hipfft` https://github.com/NixOS/nixpkgs/pull/598757#issuecomment-7684343809 
- https://github.com/NixOS/nixpkgs/pull/602167 merge in full removal of extended isa support
- https://github.com/NixOS/nixpkgs/pull/597499 double check this doesn't get reintroduced.
- `hipblaslt` per architecture build splitting, either via `kpack` or file system manipulation like `composablekernel` 
- replace `rocm-bandwidth-test` with [TransferBench](https://rocm.docs.amd.com/projects/TransferBench/en/latest/index.html) and [ROCm Validation Suite (RVS)](https://rocm.docs.amd.com/projects/ROCmValidationSuite/en/latest/index.html) (or just rvs as `rdc` depends on it)
- https://github.com/NixOS/nixpkgs/pull/604847 forward port when proto change is decided
