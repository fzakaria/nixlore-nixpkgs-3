From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Thu, 31 Dec 2026 20:44:14 +0000
Message-ID: <597062.rc5112619108@nixpkgs.nixlore.dev>
In-Reply-To: <597062.rc5092143445@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.rc5092143445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r5112619108
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
> @@ -97,29 +90,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (fetchpatch2 {
> -      name = "relax-svd-doctest-tolerance.patch";
> -      url = "https://github.com/sagemath/sage/commit/8f7b7299c985f74179555b2c7a0dad8a741bf879.patch?full_index=1";
> -      hash = "sha256-9o0t5n3oWt/NmQTRlDsad5g8g7FhSYpAV62BMvY+w2Q=";
> -    })
> +    # https://github.com/sagemath/sage/issues/32187
> +    # https://github.com/sagemath/sage/issues/37248
> +    ./patches/bad-perm_gps-tests.patch

Thanks for taking the time to trace exactly what could be an issue- I remember that I tried removing them one by one, but it just kept failing, so I just axed them all.
