From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mathematica: fix library paths
Date: Wed, 19 Jul 2017 11:07:18 +0000
Message-ID: <27440.rc128216452@nixpkgs.nixlore.dev>
In-Reply-To: <27440.rc127646850@nixpkgs.nixlore.dev>
References: <27440@nixpkgs.nixlore.dev> <27440.rc127646850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27440#discussion_r128216452
X-GitHub-Login: FRidh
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

Note that we have zlib 1.2.11 currently and not 1.2.9. I could imagine issues with using our version instead of the vendored one. From your list it seems pango is vendored already as well.
