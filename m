From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Expand hardened config
Date: Sat, 05 Aug 2017 22:10:18 +0000
Message-ID: <27970.rc131530482@nixpkgs.nixlore.dev>
In-Reply-To: <27970.rc131529396@nixpkgs.nixlore.dev>
References: <27970@nixpkgs.nixlore.dev> <27970.rc131529396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27970#discussion_r131530482
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened-config.nix b/pkgs/os-specific/linux/kernel/hardened-config.nix
> @@ -13,51 +13,112 @@ with stdenv.lib;
> [...]
>  
> -# Additional validation of commonly targetted structures
> +# Do not allow direct physical memory access (but if you must have it, at least enable STRICT mode...)
> +# DEVMEM is not set
> +STRICT_DEVMEM y
> +IO_STRICT_DEVMEM y
> +
> +# Provides some protections against SYN flooding.

https://github.com/torvalds/linux/blob/v4.12/net/ipv4/Kconfig#L264
Read this, I think we should be saying yes to this :)
