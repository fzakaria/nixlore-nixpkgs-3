From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mathematica: fix library paths
Date: Wed, 19 Jul 2017 03:21:00 +0000
Message-ID: <27440.rc128145132@nixpkgs.nixlore.dev>
In-Reply-To: <27440.patch.fb2302e115b5@nixpkgs.nixlore.dev>
References: <27440@nixpkgs.nixlore.dev> <27440.patch.fb2302e115b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27440#discussion_r128145132
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -93,6 +94,12 @@ stdenv.mkDerivation rec {
>  
>      echo "=== Running MathInstaller ==="
>      ./MathInstaller -auto -createdir=y -execdir=$out/bin -targetdir=$out/libexec/Mathematica -silent
> +
> +    # Fix library paths
> +    cd $out/libexec/Mathematica/Executables
> +    for path in mathematica MathKernel Mathematica WolframKernel wolfram; do
> +      sed -i -e 's/export LD_LIBRARY_PATH/export LD_LIBRARY_PATH=${builtins.replaceStrings ["/"] ["\\/"] "${zlib}/lib"}:\''${LD_LIBRARY_PATH}/' $path

Perhaps
```
sed -i -e 's#export LD_LIBRARY_PATH#export LD_LIBRARY_PATH=${zlib}/lib:\''${LD_LIBRARY_PATH}#' $path
```
