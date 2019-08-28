From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ensure blas produces pkg config files
Date: Wed, 28 Aug 2019 15:52:34 +0000
Message-ID: <67629.rc318660015@nixpkgs.nixlore.dev>
In-Reply-To: <67629.patch.5a14342ce163@nixpkgs.nixlore.dev>
References: <67629@nixpkgs.nixlore.dev> <67629.patch.5a14342ce163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67629#discussion_r318660015
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/blas/default.nix b/pkgs/development/libraries/science/math/blas/default.nix
> @@ -44,6 +44,19 @@ stdenv.mkDerivation rec {
> [...]
> +    # This is a copy from openblas/default.nix
> +    mkdir $out/lib/pkgconfig
> +    for alias in blas cblas lapack; do
> +      cat <<EOF > $out/lib/pkgconfig/$alias.pc
> +Name: $alias
> +Version: ${version}
> +Description: $alias provided by the BLAS package.
> +Cflags: -I$out/include

Since `blas` is a simple Fortran library it does not have includes. This is the complete file listing of `nix-build -A blas`:
```
result/
result/lib
result/lib/libblas.so.3
result/lib/libblas.so.3.8.0
result/lib/libblas.so
result/lib/libblas.a
```
