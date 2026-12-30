From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Wed, 30 Dec 2026 23:29:55 +0000
Message-ID: <597062.rc5104162762@nixpkgs.nixlore.dev>
In-Reply-To: <597062.rc5092143445@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.rc5092143445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r5104162762
X-GitHub-Login: alejo7797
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

I've looked into this some more.

I think part of the reason this test failure is hard to reproduce is that `--random-seed=` has no effect on this and other calls to libc `rand()`: https://github.com/sagemath/sage/blob/cb359e4c6e3b52e1bfc7f4f152e7db3ebd5f5d03/src/sage/groups/perm_gps/partn_ref/data_structures.pxd#L532.

There is an actual bug here, which I've (after quite some time, and with some help) managed to find a fix for: https://github.com/sagemath/sage/pull/43529. I put the probability of hitting it during a build of `sage.tests` at around 0.1% (tested this by using https://doc.sagemath.org/html/en/reference/misc/sage/misc/randstate.html#sage.misc.randstate.randstate.set_seed_libc to control libc randomness).

Not sure what is better as far as this PR goes. Skipping the tests is probably safest until someone has a look at https://github.com/sagemath/sage/pull/43529. (Though I won't complain if you vendor the fix from that over there.)
