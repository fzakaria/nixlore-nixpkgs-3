From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Tue, 08 Dec 2026 01:10:19 +0000
Message-ID: <598757.rc4834463243@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4826086100@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4826086100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4834463243
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208011019.KEukGPmFgyjYQc1y9fIX21ytC-EW6MMS1VAXGWxqnLs@z>

> diff --git a/pkgs/development/rocm-modules/10/clr/default.nix b/pkgs/development/rocm-modules/10/clr/default.nix
> @@ -238,33 +243,37 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        "90a" # MI210/MI250 - additional MFMA variants
>        # "9-4-generic" - since only 942 is valid for 6.4 target it directly
>        # 940/1 - never released publicly, maybe HPE cray specific MI3xx?
>        "942" # MI300A/X, MI325X
>        "950" # MI350X, MI355X
>        # "10-1-generic" # fine for all RDNA1 cards
> -      "1010"
> +      #"1010"

I don't have access to any of the removed architectures and don't trust 'it builds' to be 'it actually works' given the sprawling nature of the set and potential dependencies. There's very little coherence in how all of the packages handle `gfx` versions.

If anyone has access to one of these architectures and can build/test the set we can add them back. (use https://lunnova.dev/articles/nixos-nixpkgs-rocm-usage/ to not build the universe).

For resource usage it's a double edged sword. Every arch added increases the build time of already expensive packages. (ie `composable_kernel`, `hipblaslt`, anything referencing tensile)
