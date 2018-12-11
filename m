From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make pkgs.nixos and pkgs.nixosTest pure wrt NIXOS_EXTRA_MODULE_PATH
Date: Tue, 11 Dec 2018 00:52:34 +0000
Message-ID: <51852.rc240438227@nixpkgs.nixlore.dev>
In-Reply-To: <51852.rc240408756@nixpkgs.nixlore.dev>
References: <51852@nixpkgs.nixlore.dev> <51852.rc240408756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51852#discussion_r240438227
X-GitHub-Login: Ericson2314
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

Maybe we can just not put it most places, and then see what breaks :D
