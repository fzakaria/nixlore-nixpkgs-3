From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 23:11:08 +0000
Message-ID: <598757.rc4833427140@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4833427140
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207231108.WW-7sbcPhPefYJpWVgW-_5nNEBI-MRyU6LVTm923oQU@z>

> diff --git a/pkgs/development/rocm-modules/10/composable_kernel/base.nix b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
> @@ -95,43 +98,56 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ]
> +  ++ lib.optionals (gpuTargets != [ ] && !(buildTests || buildExamples)) [
>      # We intentionally set GPU_ARCHS and not AMD/GPU_TARGETS
>      # per readme this is required if archs are dissimilar
>      # In rocm-6.3.x not setting any arch flag worked
>      # but setting dissimilar arches always failed
> -    "-DGPU_ARCHS=${lib.concatStringsSep ";" gpuTargets}"
> +    (lib.cmakeFeature "GPU_ARCHS" "${lib.concatStringsSep ";" gpuTargets}")

```suggestion
    (lib.cmakeFeature "GPU_ARCHS" (lib.concatStringsSep ";" gpuTargets))
```
No need for the extra string interpolation.
