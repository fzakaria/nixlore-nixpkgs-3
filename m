From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20170409 -> 0.0.20170421
Date: Sun, 23 Apr 2017 12:17:03 +0000
Message-ID: <25127.rc112832357@nixpkgs.nixlore.dev>
In-Reply-To: <25127.rc112831664@nixpkgs.nixlore.dev>
References: <25127@nixpkgs.nixlore.dev> <25127.rc112831664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25127#discussion_r112832357
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
> @@ -35,6 +35,8 @@ let
>      KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
>      INSTALL_MOD_PATH = "\${out}";
>  
> +    NIX_CFLAGS = ["-Wno-error=cpp"];

Seems fine to me.
