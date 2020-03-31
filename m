From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Tue, 31 Mar 2020 19:58:15 +0000
Message-ID: <83888.rc401177234@nixpkgs.nixlore.dev>
In-Reply-To: <83888.patch.43873351ffed@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.patch.43873351ffed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r401177234
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    install_name_tool \
> +      -id libblas${canonicalExtension}
> +      -add_rpath ${lib.getLib blasProvider}/lib \
> +      $out/lib/libblas${canonicalExtension}
> +  fi
> +
> +  if [ -f "$out/lib/libblas.so.3" ]; then
> +    ln -s $out/lib/libblas.so.3 $out/lib/libblas.so

Should `.so.3` really be hardcoded here?
