From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Expand hardened config
Date: Sat, 05 Aug 2017 20:53:19 +0000
Message-ID: <27970.rc131529384@nixpkgs.nixlore.dev>
In-Reply-To: <27970.patch.ff10bafd0052@nixpkgs.nixlore.dev>
References: <27970@nixpkgs.nixlore.dev> <27970.patch.ff10bafd0052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27970#discussion_r131529384
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened-config.nix b/pkgs/os-specific/linux/kernel/hardened-config.nix
> @@ -13,51 +13,112 @@ with stdenv.lib;
> [...]
> +# Adds guard pages to kernel stacks (not all architectures support this yet).
> +VMAP_STACK y
>  
> -# Stricter /dev/mem
> -STRICT_DEVMEM y
> -IO_STRICT_DEVMEM y
> +# Reboot devices immediately if kernel experiences an Oops.
> +PANIC_ON_OOPS y

I believe this is better configured via sysctl, as is done by the nixos module.
EDIT: then again, I guess this doesn't preclude sysctl config so it hardly matters.
