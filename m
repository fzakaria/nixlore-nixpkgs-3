From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:23:09 +0000
Message-ID: <598757.rc4825939998@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.75598cbda42b@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.75598cbda42b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4825939998
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207132309.dBcIIVch4VFDyfhQcTaSQgpFg5WL5bFJXGz3CddUy1M@z>

> diff --git a/pkgs/development/rocm-modules/10/composable_kernel/default.nix b/pkgs/development/rocm-modules/10/composable_kernel/default.nix
> @@ -30,69 +43,196 @@ let
> [...]
> -        "device_grouped_conv3d_bwd_weight_bilinear_instance"
> -        "device_grouped_conv3d_bwd_weight_scale_instance"
> +        "device_grouped_conv3d_bwd_weight_bilinear_ndhwgc_instance"
> +        "device_grouped_conv3d_bwd_weight_ndhwgc_instance"
> +        "device_grouped_conv3d_bwd_weight_scale_ndhwgc_instance"
> +      ];
> +    };
> +    grouped_conv_bwd_3d3 = {

Splitting like this is based only on build time of the worst groups and could be further improved. 

Building on multiple machines often I regularly saw a single long build on 1 make target choke out all progress on building the package set.
