From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: 6.8 -> 8.0
Date: Mon, 06 Nov 2017 00:24:31 +0000
Message-ID: <31298.rc148977114@nixpkgs.nixlore.dev>
In-Reply-To: <31298.patch.85eac6ff730d@nixpkgs.nixlore.dev>
References: <31298@nixpkgs.nixlore.dev> <31298.patch.85eac6ff730d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31298#discussion_r148977114
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
> @@ -1,42 +1,183 @@
> [...]
> +    # taken from the homepage
> +    longDescription = ''
> +      SageMath is a free open-source mathematics software system licensed under the GPL. It builds on top of many existing open-source packages: NumPy, SciPy, matplotlib, Sympy, Maxima, GAP, FLINT, R and many more. Access their combined power through a common, Python-based language or directly via interfaces or wrappers.
> +      Mission: Creating a viable free open source alternative to Magma, Maple, Mathematica and Matlab.
> +    '';
>      license = stdenv.lib.licenses.gpl2Plus;
> -    broken = true;
> +    platforms = stdenv.lib.platforms.all;

Do you actually expect this to build on Darwin? And on Cygwin? I would put `linux` for now…
