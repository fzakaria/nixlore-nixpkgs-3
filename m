From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Fri, 18 Dec 2026 01:36:31 +0000
Message-ID: <598757.rc4971715488@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4943835385@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4943835385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4971715488
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218013631.5Xmx_vl4xnlMFJJt-zZKz6TTdIjBQkmUvbI0qOSUT5Y@z>

> diff --git a/pkgs/development/rocm-modules/10/miopen/default.nix b/pkgs/development/rocm-modules/10/miopen/default.nix
> @@ -120,42 +111,30 @@ let
> [...]
>    };
>    sourceRoot = "${finalAttrs.src.name}/projects/miopen";
>  
> -  env.CFLAGS = cFlags;
> -  env.CXXFLAGS = cFlags;
> +  env = {
> +    CFLAGS = cFlags;
> +    ROCM_PATH = clr;

Not sure the mechanism: `ROCM_PATH = clr` is equivalent to `clr.outPath`. Testing now it's not actually used in the build so I'll remove it.
