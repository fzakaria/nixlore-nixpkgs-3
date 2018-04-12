From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcalc: init at 1.23
Date: Thu, 12 Apr 2018 16:56:37 +0000
Message-ID: <38796.rc181151676@nixpkgs.nixlore.dev>
In-Reply-To: <38796.patch.88ec61f7ca9d@nixpkgs.nixlore.dev>
References: <38796@nixpkgs.nixlore.dev> <38796.patch.88ec61f7ca9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38796#discussion_r181151676
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/lcalc/default.nix b/pkgs/development/libraries/science/math/lcalc/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  src = fetchurl {
> +    # original at http://oto.math.uwaterloo.ca/~mrubinst/L_function_public/CODE/L-${version}.tar.gz, no longer available
> +    # "newer" version at google code https://code.google.com/archive/p/l-calc/source/default/source
> +    url = "http://mirrors.mit.edu/sage/spkg/upstream/lcalc/lcalc-${version}.tar.bz2";
> +    sha256 = "1c6dsdshgxhqppjxvxhp8yhpxaqvnz3d1mlh26r571gkq8z2bm43";
> +  };
> +
> +  preConfigure = "cd src";

Please use `sourceRoot`: https://nixos.org/nixpkgs/manual/#ssec-unpack-phase
