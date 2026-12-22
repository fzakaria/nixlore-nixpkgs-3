From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] abracadabra, libcircle, nfs-ganesha, ntirpc and 4 more: enable strictDeps and structuredAttrs
Date: Tue, 22 Dec 2026 16:35:10 +0000
Message-ID: <605516.rc5020485872@nixpkgs.nixlore.dev>
In-Reply-To: <605516.patch.82fc3c580814@nixpkgs.nixlore.dev>
References: <605516@nixpkgs.nixlore.dev> <605516.patch.82fc3c580814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605516#discussion_r5020485872
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmolcas/package.nix b/pkgs/by-name/op/openmolcas/package.nix
> @@ -92,18 +93,31 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      substituteInPlace cmake/custom/nevpt2.cmake \
>        --subst-var-by "nevpt2_src_url" "file://${nevpt2Src}"
> +
> +    # FindGSL of QCMaquis only looks for gsl-config in PATH
> +    substituteInPlace cmake/custom/qcmaquis.cmake --replace-fail \
> +      "-DCMAKE_SKIP_BUILD_RPATH=ON" \
> +      "-DCMAKE_SKIP_BUILD_RPATH=ON -DGSL_CONFIG_EXECUTABLE=${lib.getDev gsl}/bin/gsl-config"

putting `gsl` into `nativeBuildInputs` should ensure gsl-config is in PATH?
