From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make pkgs.nixos and pkgs.nixosTest pure wrt NIXOS_EXTRA_MODULE_PATH
Date: Mon, 10 Dec 2018 22:38:11 +0000
Message-ID: <51852.rc240408756@nixpkgs.nixlore.dev>
In-Reply-To: <51852.patch.21b0ca42b6c9@nixpkgs.nixlore.dev>
References: <51852@nixpkgs.nixlore.dev> <51852.patch.21b0ca42b6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51852#discussion_r240408756
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
> @@ -6,7 +6,8 @@
>    # Nixpkgs, for qemu, lib and more
>  , pkgs
>  , # NixOS configuration to add to the VMs
> -  extraConfigurations ? []
> +  extraConfigurations ? let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";
> +                        in if e == "" then [] else [(import e)]

Hrm, a bit ugly to proliferate this code around. Are there nicer ways to accomplish this?
