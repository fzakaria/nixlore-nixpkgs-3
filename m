From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 14:00:39 +0000
Message-ID: <598757.rc4826395449@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.a5dbd9a40bf2@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.a5dbd9a40bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4826395449
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207140039.EQvGEhEFbnG6GLAgX4S0GHZVdHAL4mpki5IPLHJYiFE@z>

> diff --git a/pkgs/development/rocm-modules/10/rocwmma/default.nix b/pkgs/development/rocm-modules/10/rocwmma/default.nix
> @@ -60,11 +59,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    rocm-smi
> +    amdsmi
>      gtest
>      rocblas
>    ];
>  
> +  # The gemm test TUs are extremely memory heavy. Limit parallelism to avoid running out of memory
> +  preConfigure = lib.optionalString buildExtendedTests ''

Compiling the extended tests requires careful control over concurrency and likely just a big machine in general. Regularly oom'd even on a 128GB machine.
