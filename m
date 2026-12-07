From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:36:48 +0000
Message-ID: <598757.rc4826104217@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4826104217
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207133648.19DxmD03au4zTGN3KRKwSBFEKzmWjwSAvsqO_bLN2Wo@z>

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

Did these get removed upstream?
If they are still there, I think we should keep them as well.
