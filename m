From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Tue, 29 Dec 2026 23:03:36 +0000
Message-ID: <597062.rc5092143445@nixpkgs.nixlore.dev>
In-Reply-To: <597062.patch.0884539c7874@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.patch.0884539c7874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r5092143445
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229230336.GMz8JTjBZrb8h8buAGC3fMqCSOgoR9q6zRUK38kXrgQ@z>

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

```suggestion
```
Is this patch still needed? None of the tests fail for me without it. I tried running the tests in `src/sage/groups/perm_gps/partn_ref/data_structures.pyx` with a whole bunch of random seeds (~200 of them) to make sure I didn't get lucky and got no failures.
