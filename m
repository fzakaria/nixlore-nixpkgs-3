From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 16:59:48 +0000
Message-ID: <39981.rc198914404@nixpkgs.nixlore.dev>
In-Reply-To: <39981.patch.398dad270a0f@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.patch.398dad270a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198914404
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
> @@ -1,230 +1,231 @@
> [...]
> +      pybrial = self.callPackage ./pybrial.nix {};
> +
> +      sagelib = python.pkgs.callPackage ./sagelib.nix {
> +        inherit flint ecl pari glpk eclib;
> +        inherit sage-src openblas-blas-pc openblas-cblas-pc openblas-lapack-pc pynac singular;
> +        linbox = nixpkgs.linbox.override { withSage = true; };
> +        # tracking: https://trac.sagemath.org/ticket/24927
> +        arb = nixpkgs.arb.overrideDerivation (attrs: rec {

Avoid `overrideDerivation`, `overrideAttrs` is typically what you want.
