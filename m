From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cross build packages in extlinux builder when hostPlafrom differs from buildPlatform
Date: Fri, 31 May 2019 17:23:02 +0000
Message-ID: <62318.rc289480526@nixpkgs.nixlore.dev>
In-Reply-To: <62318.patch.b94b76e20aaf@nixpkgs.nixlore.dev>
References: <62318@nixpkgs.nixlore.dev> <62318.patch.b94b76e20aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62318#discussion_r289480526
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
> @@ -8,7 +8,8 @@ let
>  
>    timeoutStr = if blCfg.timeout == null then "-1" else toString blCfg.timeout;
>  
> -  builder = import ./extlinux-conf-builder.nix { pkgs = pkgs.buildPackages; };
> +  builderPkgs = if (pkgs.stdenv.hostPlatform != pkgs.stdenv.buildPlatform) then pkgs else pkgs.buildPackages;
> +  builder = import ./extlinux-conf-builder.nix { pkgs = builderPkgs; };

I wolud just do ```pkgs = pkgs.buildPackages```. On hostPlatform == buildPlatform, it will be the same as pkgs. This would remove the above condition.
