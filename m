From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Wed, 16 Dec 2026 09:53:28 +0000
Message-ID: <598757.rc4943835385@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.c0c917467a5f@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.c0c917467a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4943835385
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216095328.wvOvwwsjmT6oARSqysse_DAFA659a775ZgQBeXm8ZY8@z>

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

Does this work without `.outPath` here? (IIRC other places append outPath)
