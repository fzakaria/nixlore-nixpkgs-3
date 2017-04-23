From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20170409 -> 0.0.20170421
Date: Sun, 23 Apr 2017 11:39:45 +0000
Message-ID: <25127.rc112831664@nixpkgs.nixlore.dev>
In-Reply-To: <25127.patch.8deb0e104fda@nixpkgs.nixlore.dev>
References: <25127@nixpkgs.nixlore.dev> <25127.patch.8deb0e104fda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25127#discussion_r112831664
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
> @@ -35,6 +35,8 @@ let
>      KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
>      INSTALL_MOD_PATH = "\${out}";
>  
> +    NIX_CFLAGS = ["-Wno-error=cpp"];

This makes it compile on older kernel, but also discard the original warnings. We can show warnings in modules (the module which sets up an wireguard interface) when older kernel version are used. However there is no guarantee that users will use the module instead of manual configuration or wg-quick. All in all this would only affect user, who manually set a different kernel version, as the the default kernel version is at least 4.4 since March 2016.
