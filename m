From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: 6.8 -> 8.0
Date: Mon, 06 Nov 2017 00:50:04 +0000
Message-ID: <31298.rc148978005@nixpkgs.nixlore.dev>
In-Reply-To: <31298.rc148977114@nixpkgs.nixlore.dev>
References: <31298@nixpkgs.nixlore.dev> <31298.rc148977114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31298#discussion_r148978005
X-GitHub-Login: timokau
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

I have no Idea, I thought it would be best to take an optimistic approach and restrict it when its not working. If I'd restrict the platform to linux now, probably nobody would test it for other platforms.

I don't know what the policy here is though, and I'll of course update that if the policy is to only add the platforms that were actually tested.
