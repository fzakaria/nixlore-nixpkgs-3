From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Sat, 14 Mar 2020 22:47:28 +0000
Message-ID: <75827.rc392625375@nixpkgs.nixlore.dev>
In-Reply-To: <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r392625375
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -122,18 +121,40 @@ in buildPythonPackage rec {
> [...]
>      export TORCH_CUDA_ARCH_LIST="${lib.strings.concatStringsSep ";" final_cudaArchList}"
>      export CC=${cudatoolkit.cc}/bin/gcc CXX=${cudatoolkit.cc}/bin/g++
>    '' + lib.optionalString (cudaSupport && cudnn != null) ''
>      export CUDNN_INCLUDE_DIR=${cudnn}/include
>    '';
>  
> +  patches = [
> +    (fetchpatch {

do you mind adding comments as to why these patches are necessary and when to remove them?
```suggestion
    # Does X, Y, and Z. Can be removed >=1.4.1
    (fetchpatch {
```
