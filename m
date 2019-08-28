From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ensure blas produces pkg config files
Date: Wed, 28 Aug 2019 15:38:15 +0000
Message-ID: <67629.rc318652373@nixpkgs.nixlore.dev>
In-Reply-To: <67629.rc318636435@nixpkgs.nixlore.dev>
References: <67629@nixpkgs.nixlore.dev> <67629.rc318636435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67629#discussion_r318652373
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/blas/default.nix b/pkgs/development/libraries/science/math/blas/default.nix
> @@ -44,6 +44,19 @@ stdenv.mkDerivation rec {
>      install ${dashD} -m755 libblas.so.${version} "$out/lib/libblas.so.${version}"
>      ln -s libblas.so.${version} "$out/lib/libblas.so.3"
>      ln -s libblas.so.${version} "$out/lib/libblas.so"
> +    # Write pkgconfig aliases. Upstream report:
> +    # https://github.com/xianyi/OpenBLAS/issues/1740

I think the discussion in that ticket is quite useful even though it is talking about `openblas`. I can remove the comment if that is going to stop this being accepted.
