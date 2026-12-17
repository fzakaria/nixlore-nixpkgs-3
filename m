From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cutlass: fix CMake 4.5 FindCUDAToolkit alias regression
Date: Thu, 17 Dec 2026 14:25:45 +0000
Message-ID: <603108.c7809077828@nixpkgs.nixlore.dev>
In-Reply-To: <603108@nixpkgs.nixlore.dev>
References: <603108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603108#issuecomment-7809077828
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603108 --extra-nixpkgs-config '{ cudaCapabilities = [ "12.1" ]; cudaSupport = true; allowBroken = true; allowUnfree = true; }'`
Commit: `730639987777eaddbfb2c132e46c51cad4bde9eb`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- mistral-rs

  ✅ 8 packages built:

- cudaPackages.cutlass
- python314Packages.deep-gemm
- python313Packages.deep-gemm
- python314Packages.deepspeed
- cudaPackages.dali
- python314Packages.nvidia-dali
- python313Packages.deepspeed
- python313Packages.nvidia-dali

---

mistral-rs
<pre>   Compiling hashbrown v0.15.5
error: failed to run custom build command for `cudarc v0.19.10`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/cudarc-e2f03fcf6ccee59a/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-env-changed=CUDARC_CUDA_VERSION
  cargo:rerun-if-env-changed=CUDA_HOME
  cargo:rerun-if-env-changed=CUDA_PATH
  cargo:rerun-if-env-changed=CUDA_ROOT
  cargo:rerun-if-env-changed=CUDA_TOOLKIT_ROOT_DIR
  cargo:rerun-if-env-changed=CUDNN_LIB

  --- stderr

  thread &#x27;main&#x27; (4278) panicked at /build/mistral-rs-0.9.5-vendor/source-registry-0/cudarc-0.19.10/build.rs:183:5:
  Unsupported cuda toolkit version: `13.5`. Please raise a github issue.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
