From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Tue, 08 Dec 2026 01:23:54 +0000
Message-ID: <598757.rc4834571543@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4826104217@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4826104217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4834571543
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208012354.rv4d6V1PXFoFm-9HZYR6dlQF4ckamK883oRErCZPBiU@z>

> diff --git a/pkgs/development/rocm-modules/10/composable_kernel/base.nix b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
> @@ -20,11 +20,9 @@
> [...]
>    miOpenReqLibsOnly ? true,
>    withDeprecatedKernels ? false,
> +  dlKernels ? false,
>    gpuTargets ? (
>      clr.localGpuTargets or [
> -      "gfx900"
> -      "gfx906"
> -      "gfx908"

https://github.com/ROCm/rocm-libraries/blob/9cd0438867e0242e2b37f509490945966c235ef8/projects/composablekernel/library/src/tensor_operation_instance/gpu/CMakeLists.txt#L145

For `gfx900` `gfx906` it looks like yes. `gfx908` might also fall out, I can't remember the interpretation of `NON_WMMA_TARGETS` in the later code.
