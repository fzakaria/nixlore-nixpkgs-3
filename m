From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cross build packages in extlinux builder when hostPlafrom differs from buildPlatform
Date: Fri, 31 May 2019 21:27:06 +0000
Message-ID: <62318.rc289555884@nixpkgs.nixlore.dev>
In-Reply-To: <62318.rc289480526@nixpkgs.nixlore.dev>
References: <62318@nixpkgs.nixlore.dev> <62318.rc289480526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62318#discussion_r289555884
X-GitHub-Login: kampka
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

Pushed the revert to a second branch to keep it clean
#62333

Tests work out well so far, but the sd-image does not build for me (uboot won't compile), so that part is untested. Will close this PR when #62333 is accepted.
