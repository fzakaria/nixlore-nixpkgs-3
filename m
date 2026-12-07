From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 14:01:26 +0000
Message-ID: <598757.rc4826404818@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.a5dbd9a40bf2@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.a5dbd9a40bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4826404818
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207140126.ZQqLiuJCl3E1N2DraFTWpJF_9fvfkdMfZjalXmQO7BY@z>

> diff --git a/pkgs/development/rocm-modules/10/rocwmma/test-gemm-validate.nix b/pkgs/development/rocm-modules/10/rocwmma/test-gemm-validate.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rocwmma.test
> +  ];
> +
> +  testScript = ''
> +    rocm-smi
> +
> +    # run single test from the suite to check end to end works
> +    ${rocwmma.test}/bin/gemm_PGR1_LB2_MP0_MB_CP_BLK-validate \

Tests the oom generator actually succeeded.
