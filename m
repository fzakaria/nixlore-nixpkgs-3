From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: improve the example that shows how to include nvidia_x11 in boot.extraModulePackages
Date: Tue, 17 Sep 2019 11:17:02 +0000
Message-ID: <68950.rc325111164@nixpkgs.nixlore.dev>
In-Reply-To: <68950.patch.be3dae2e3ac9@nixpkgs.nixlore.dev>
References: <68950@nixpkgs.nixlore.dev> <68950.patch.be3dae2e3ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68950#discussion_r325111164
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -108,7 +108,7 @@ in
>      boot.extraModulePackages = mkOption {
>        type = types.listOf types.package;
>        default = [];
> -      example = literalExample "[ pkgs.linuxPackages.nvidia_x11 ]";
> +      example = literalExample "[ config.boot.kernelPackages.nvidia_x11 ]";

Can you put something similar to what's in the wiki as the description?
Just a note that you should always use `config.boot.kernelPackages` to ensure it's the correct module set.
