From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Wed, 09 Dec 2026 03:06:18 +0000
Message-ID: <598757.rc4851049435@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.e9d2c51f2bf9@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.e9d2c51f2bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4851049435
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209030618.asLoTlMrmqavwc30EFbB8d7copOA3WwJWQ28xQmmew8@z>

> diff --git a/pkgs/development/rocm-modules/10/rccl/default.nix b/pkgs/development/rocm-modules/10/rccl/default.nix
> @@ -74,14 +79,18 @@ stdenv.mkDerivation (finalAttrs: {
>      autoPatchelfHook # ASAN doesn't add rpath without this
>    ];
>  
> +  # libibverbs, libmlx5 and libionic are dlopen'd rather than DT_NEEDED, so they would not reach
> +  # the runpath. Losing them is quiet: RCCL logs at INFO and falls back to the socket transport.
> +  # (autoPatchelfHook only applies runtimeDependencies to executables)
> +  appendRunpaths = [ "${lib.getLib rdma-core}/lib" ];

/10 version of
- https://github.com/NixOS/nixpkgs/pull/597498
