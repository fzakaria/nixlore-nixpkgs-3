From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Expand hardened config
Date: Sat, 05 Aug 2017 20:53:01 +0000
Message-ID: <27970.rc131529379@nixpkgs.nixlore.dev>
In-Reply-To: <27970.patch.ff10bafd0052@nixpkgs.nixlore.dev>
References: <27970@nixpkgs.nixlore.dev> <27970.patch.ff10bafd0052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27970#discussion_r131529379
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened-config.nix b/pkgs/os-specific/linux/kernel/hardened-config.nix
> @@ -13,51 +13,112 @@ with stdenv.lib;
> [...]
>  PAGE_POISONING y
>  PAGE_POISONING_NO_SANITY y
>  PAGE_POISONING_ZERO y
>  
> -CC_STACKPROTECTOR_REGULAR n
> -CC_STACKPROTECTOR_STRONG y
> +# Adds guard pages to kernel stacks (not all architectures support this yet).
> +VMAP_STACK y

Already enabled above, but under a guard.
