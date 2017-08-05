From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Expand hardened config
Date: Sat, 05 Aug 2017 20:51:21 +0000
Message-ID: <27970.rc131529344@nixpkgs.nixlore.dev>
In-Reply-To: <27970.patch.ff10bafd0052@nixpkgs.nixlore.dev>
References: <27970@nixpkgs.nixlore.dev> <27970.patch.ff10bafd0052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27970#discussion_r131529344
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened-config.nix b/pkgs/os-specific/linux/kernel/hardened-config.nix
> @@ -13,51 +13,112 @@ with stdenv.lib;
> [...]
> +# Report any dangerous memory permissions (not available on all archs).
> +DEBUG_WX y
>  
> -${optionalString (versionAtLeast version "4.10") ''
> -  BUG_ON_DATA_CORRUPTION y # BUG if kernel struct validation detects corruption
> -''}
> +# Use -fstack-protector-strong (gcc 4.9+) for best stack canary coverage.
> +CC_STACKPROTECTOR y

This duplicates some config near the bottom. Please check that we actually end up selecting the strong variant, I recall having some problems with the config choosing normal instead (hence explicitly deselecting the normal variant).
