From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maa-assistant-arknights: 5.24.2 -> 6.23.4
Date: Mon, 19 Oct 2026 03:18:14 +0000
Message-ID: <575756.rc4310042366@nixpkgs.nixlore.dev>
In-Reply-To: <575756.patch.6338476db427@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev> <575756.patch.6338476db427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756#discussion_r4310042366
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019031814.UswH9Qsfip6NRQokLRVDlpF-7luMS9zhPKuXJuEWCPE@z>

> diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
> @@ -58,19 +58,33 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
>    ]
>    ++ lib.optionals cudaSupport [
> +    (lib.cmakeFeature "CUDA_DIRECTORY" "${lib.getDev cudaPackages.cuda_cudart}")
>      (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
>    ];
>  
> +  # Export installed headers and use CMake's CUDA architecture selection.
> +  postPatch = ''

could it upstream?
