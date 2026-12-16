From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Wed, 16 Dec 2026 09:47:48 +0000
Message-ID: <598757.rc4943751434@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.c0c917467a5f@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.c0c917467a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4943751434
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216094748.r6rMeOqVvffoKrSeiM4QftqV3uhpRW8YX6_dzVJOveo@z>

> diff --git a/pkgs/development/rocm-modules/10/llvm/default.nix b/pkgs/development/rocm-modules/10/llvm/default.nix
> @@ -293,86 +292,15 @@ let
> [...]
> -      })
> -      # TODO: consider reapplying "Don't include aliases in RegisterClassInfo::IgnoreCSRForAllocOrder"
> -      # it was reverted as it's a pessimization for non-GPU archs, but this compiler
> -      # is used mostly for amdgpu
> -    ];
> +    patches =
> +      [ ]
> +      ++ old.patches

```suggestion
      old.patches
```
Unless this was intentional?
