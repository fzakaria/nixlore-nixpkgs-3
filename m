From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Expand hardened config
Date: Sat, 05 Aug 2017 20:47:40 +0000
Message-ID: <27970.rc131529284@nixpkgs.nixlore.dev>
In-Reply-To: <27970.patch.ff10bafd0052@nixpkgs.nixlore.dev>
References: <27970@nixpkgs.nixlore.dev> <27970.patch.ff10bafd0052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27970#discussion_r131529284
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened-config.nix b/pkgs/os-specific/linux/kernel/hardened-config.nix
> @@ -13,51 +13,112 @@ with stdenv.lib;
> [...]
> +# Reboot devices immediately if kernel experiences an Oops.
> +PANIC_ON_OOPS y
> +PANIC_TIMEOUT -1
> +
> +# Keep root from altering kernel memory via loadable modules.
> +# MODULES is not set
> +
> +# But if MODULE y is needed, at least they must be signed with a per-build key.

Will this work, given that we don't actually provide a signing key? Also, for nixos there's a module that restricts kernel module loading once the system is up and running, which I think is a bit better (EDIT: compared to disabling module loading outright).
