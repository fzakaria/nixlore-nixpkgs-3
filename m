From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Expand hardened config
Date: Sat, 05 Aug 2017 22:06:12 +0000
Message-ID: <27970.rc131530429@nixpkgs.nixlore.dev>
In-Reply-To: <27970.rc131529440@nixpkgs.nixlore.dev>
References: <27970@nixpkgs.nixlore.dev> <27970.rc131529440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27970#discussion_r131530429
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened-config.nix b/pkgs/os-specific/linux/kernel/hardened-config.nix
> @@ -13,51 +13,112 @@ with stdenv.lib;
> [...]
> +
> +${optionalString (versionOlder version "4.11") ''
> +  DEBUG_RODATA y
> +  DEBUG_SET_MODULE_RONX y
> +''}
>  
>  ${optionalString (versionAtLeast version "4.11") ''
> +  STRICT_KERNEL_RWX y

As long as nothing touches `ARCH_OPTIONAL_KERNEL_RWX`, you are right
