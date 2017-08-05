From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-minipli: Init at 4.9.40
Date: Sat, 05 Aug 2017 09:06:27 +0000
Message-ID: <27935.rc131518077@nixpkgs.nixlore.dev>
In-Reply-To: <27935.patch.ab083487db08@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev> <27935.patch.ab083487db08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935#discussion_r131518077
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/grsecurity-config.nix b/pkgs/os-specific/linux/kernel/grsecurity-config.nix
> @@ -0,0 +1,117 @@
> +{ stdenv, version }:
> +
> +with stdenv.lib;
> +
> +''
> +GCC_PLUGINS y
> +
> +# Auto configuration with these constraints will enable most of the

This comment no longer applies. The reason I originally did not list out every config is that it is verbose and makes it hard to tell how this config deviates from what upstream recommends. Comments like "something about symlinks" could be construed as toggling things without due consideration.
