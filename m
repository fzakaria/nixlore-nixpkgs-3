From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Thu, 17 Dec 2026 03:23:03 +0000
Message-ID: <598757.rc4956776744@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4943751434@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4943751434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4956776744
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217032303.DGZm-eZKhIJXMnJ2FROGjE4DXJiUNTZXnkolX6VZRUs@z>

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

Nope, probably cycled a few changes through the line. I'll revisit the file.
