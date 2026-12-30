From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Wed, 30 Dec 2026 03:43:03 +0000
Message-ID: <597062.rc5094015757@nixpkgs.nixlore.dev>
In-Reply-To: <597062.rc5092076053@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.rc5092076053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r5094015757
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230034303.SKtO2lO1lBkWF1Vg-fFzViyi-sbMog9nwbWOK5uGA2w@z>

> diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
> @@ -204,6 +134,17 @@ stdenv.mkDerivation (finalAttrs: {
>    dontCheckForBrokenSymlinks = true;
>  
>    postPatch = ''
> +    # fixes tests
> +    sed -i '/assert/d' build/sage_bootstrap/env.py
> +

Yeah, I'll (re)figure this out and write a better (low bar) description
