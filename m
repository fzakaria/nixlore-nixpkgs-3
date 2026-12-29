From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Tue, 29 Dec 2026 22:54:50 +0000
Message-ID: <597062.rc5092076053@nixpkgs.nixlore.dev>
In-Reply-To: <597062.patch.0884539c7874@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.patch.0884539c7874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r5092076053
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229225450.zTWSbEXdbxMOXrMJhgUtRnYsnAsuHTm4qtsV6KvqScM@z>

> diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
> @@ -204,6 +134,17 @@ stdenv.mkDerivation (finalAttrs: {
>    dontCheckForBrokenSymlinks = true;
>  
>    postPatch = ''
> +    # fixes tests
> +    sed -i '/assert/d' build/sage_bootstrap/env.py
> +

This probably deserves a bit more explanation in the comment. The issue is [this new test](https://github.com/sagemath/sage/blob/10.10/src/sage_docbuild/bootstrap_test.py), right?
