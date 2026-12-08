From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Tue, 08 Dec 2026 05:46:24 +0000
Message-ID: <598757.rc4836495531@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4826086100@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4826086100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4836495531
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208054624.RZWiaROiJFa7jX0AFkWSWECm4sNXSm9BPUG3vz9HLaU@z>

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

I stand corrected https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-7506294725. I'll add them back in the various places.
https://github.com/ROCm/TheRock/blob/therock-10.0/SUPPORTED_GPUS.md for the list. One didn't build for 10.0 but builds for later versions.
