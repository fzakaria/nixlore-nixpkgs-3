From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cuda_cudart: expose CRT headers to host compilers on CUDA 12
Date: Tue, 29 Dec 2026 14:15:32 +0000
Message-ID: <607420.rc5086831731@nixpkgs.nixlore.dev>
In-Reply-To: <607420.patch.5c52d79eaee2@nixpkgs.nixlore.dev>
References: <607420@nixpkgs.nixlore.dev> <607420.patch.5c52d79eaee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607420#discussion_r5086831731
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229141532.TazAzD8CvM9VmxdGkci7zn2XWirYYVKF6LJbtwefOEk@z>

> diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
> @@ -106,6 +108,16 @@ buildRedist (finalAttrs: {
>    # "Never again", cf. https://github.com/NixOS/nixpkgs/pull/457424
>    disallowedRequisites = [ (lib.getBin cuda_nvcc) ];
>  
> +  passthru.tests.host-headers = backendStdenv.mkDerivation {
> +    name = "${finalAttrs.finalPackage.name}-host-headers";
> +    strictDeps = true;

```suggestion
    __structuredAttrs = true;
    strictDeps = true;
```
