From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Wed, 09 Dec 2026 04:20:46 +0000
Message-ID: <598757.rc4851564326@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4826104217@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4826104217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4851564326
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209042046.awhDwG_Upb1QFcZ_2oROOHzZMUKHWwwctBMNguJx-rg@z>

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

Went with just building the whole set following therock's compatibility file. It should still build for all three :shrug: as to whether it functions well. https://github.com/NixOS/nixpkgs/pull/598757/changes/4b6c3e5ae49feee1c2147c72bc150f1e409d250f
