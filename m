From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Expand hardened config
Date: Sat, 05 Aug 2017 20:54:06 +0000
Message-ID: <27970.rc131529396@nixpkgs.nixlore.dev>
In-Reply-To: <27970.patch.ff10bafd0052@nixpkgs.nixlore.dev>
References: <27970@nixpkgs.nixlore.dev> <27970.patch.ff10bafd0052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27970#discussion_r131529396
X-GitHub-Login: joachifm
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

Is this not a standard feature? There's been a sysctl to enable tcp syncookies since forever, as I recall.
