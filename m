From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Expand hardened config
Date: Sat, 05 Aug 2017 22:47:51 +0000
Message-ID: <27970.rc131531089@nixpkgs.nixlore.dev>
In-Reply-To: <27970.rc131529422@nixpkgs.nixlore.dev>
References: <27970@nixpkgs.nixlore.dev> <27970.rc131529422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27970#discussion_r131531089
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened-config.nix b/pkgs/os-specific/linux/kernel/hardened-config.nix
> @@ -13,51 +13,112 @@ with stdenv.lib;
> [...]
> -# Wipe on free with page_poison=1
> +# Perform usercopy bounds checking.
> +HARDENED_USERCOPY y
> +
> +# Randomize allocator freelists.
> +SLAB_FREELIST_RANDOM y
> +
> +# Allow allocator validation checking to be enabled (see "slub_debug P" below).

Depends on which slub debugging features are enabled. The options are documented here: https://www.kernel.org/doc/Documentation/vm/slub.txt
