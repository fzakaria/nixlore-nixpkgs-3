From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Support 32bit EFI on 64bit platforms
Date: Tue, 05 Mar 2019 22:00:41 +0000
Message-ID: <54625.rc262709223@nixpkgs.nixlore.dev>
In-Reply-To: <54625.patch.e51a8402597b@nixpkgs.nixlore.dev>
References: <54625@nixpkgs.nixlore.dev> <54625.patch.e51a8402597b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54625#discussion_r262709223
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -75,15 +74,15 @@ let
>    bootDeviceCounters = fold (device: attr: attr // { "${device}" = (attr."${device}" or 0) + 1; }) {}
>      (concatMap (args: args.devices) cfg.mirroredBoots);
>  
> -  convertedFont = (pkgs.runCommand "grub-font-converted.pf2" {}
> +  convertedFont = (targetPkgs.runCommand "grub-font-converted.pf2" {}

convertedFont and defaultSplash shouldn't need targetPkgs - they should be the same regardless of architecture.
