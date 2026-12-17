From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Thu, 17 Dec 2026 03:25:39 +0000
Message-ID: <598757.rc4956794377@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4943835385@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4943835385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4956794377
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217032539.6YkLVb7UjsIQ7l-9ksIKp6tfp2g3chbOr0nNC_iChHU@z>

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

Not sure, I'll double check. (it did build with the change so something subtle is happening)
