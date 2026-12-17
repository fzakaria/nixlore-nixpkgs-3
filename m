From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verus: init at 0.2026.12.13.c2ee748
Date: Thu, 17 Dec 2026 23:36:01 +0000
Message-ID: <595697.rc4970771795@nixpkgs.nixlore.dev>
In-Reply-To: <595697.rc4970227496@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.rc4970227496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4970771795
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217233601.IK_0ERklpnp3nwgJ4QVbk7vWIK8EW0WlysRgyi4PEA0@z>

> diff --git a/pkgs/by-name/cv/cvc5/package.nix b/pkgs/by-name/cv/cvc5/package.nix
> @@ -48,7 +49,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Bug fixes from the cvc5 source tree
> +    (symfpu.overrideAttrs {
> +      postPatch = ''
> +        for p in ${finalAttrs.src}/cmake/deps-utils/symfpu-*.patch; do
> +          patch -p1 < "$p"
> +        done
> +      '';
> +    })

We can but it's going to break packages that override `symfpu` themselves, because the patches won't apply there. Let me look into those further
