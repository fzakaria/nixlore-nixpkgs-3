From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Tue, 17 Oct 2023 09:20:29 +0000
Message-ID: <76233.rc1361796832@nixpkgs.nixlore.dev>
In-Reply-To: <76233.patch.07f0607b901a@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev> <76233.patch.07f0607b901a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#discussion_r1361796832
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -546,6 +546,18 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>      fullName = "Non-Profit Open Software License 3.0";
>    };
>  
> +  nvidiaCuda = {
> +    fullName = "CUDA Toolkit Supplement to Software License Agreement for NVIDIA Software Development Kits";

Maybe we should use the same name as conda does, "CUDA Toolkit End User License Agreement (EULA)", cf https://anaconda.org/conda-forge/cudatoolkit. I think we should also include the same notice they say they got NVidia to review:

> By downloading and using the packages, you accept the terms and conditions of the CUDA EULA - https://docs.nvidia.com/cuda/eula/index.html

I'd like this to be displayed at https://search.nixos.org/packages?channel=unstable&show=cudaPackages.cudatoolkit&size=1&sort=relevance&type=packages&query=cudatoolkit
