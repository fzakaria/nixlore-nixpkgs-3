From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Tue, 29 Dec 2026 22:53:04 +0000
Message-ID: <597062.rc5092062817@nixpkgs.nixlore.dev>
In-Reply-To: <597062.patch.0884539c7874@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.patch.0884539c7874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r5092062817
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229225304.9FJdNqZEsU6ZBL5nntSXG6JJSgHqGVsaky7uCoNQb_s@z>

> diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
> @@ -204,6 +134,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # https://github.com/sagemath/sage/issues/40784
> +    substituteInPlace src/sage/schemes/elliptic_curves/gp_simon.py \
> +      --replace-fail '(0, 2, [])' '...'
> +
> +    # https://github.com/sagemath/sage/pull/42910
> +    substituteInPlace src/sage/misc/sagedoc.py \
> +      --replace-fail "   <span" "   ...<span"
> +

https://github.com/sagemath/sage/pull/42910 got merged so we can grab https://github.com/sagemath/sage/commit/01c1e152abadd42e13f781cd4f43f8d92395f0f0 in `bugfixPatches` rather than do this.
