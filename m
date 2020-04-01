From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Wed, 01 Apr 2020 14:41:59 +0000
Message-ID: <83888.rc401669264@nixpkgs.nixlore.dev>
In-Reply-To: <83888.rc401176871@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.rc401176871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r401669264
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  done
> +
> +  install -D "$libblas" $out/lib/libblas${canonicalExtension}
> +
> +  if command -v patchelf > /dev/null; then
> +    patchelf --set-soname libblas${canonicalExtension} $out/lib/libblas${canonicalExtension}
> +    patchelf --set-rpath "$(patchelf --print-rpath $out/lib/libblas${canonicalExtension}):${lib.getLib blasProvider}/lib" $out/lib/libblas${canonicalExtension}
> +  elif command -v install_name_tool > /dev/null; then

install_name_tool is for macOS / mach-o, patchelf only works on ELFs.
