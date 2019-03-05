From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Support 32bit EFI on 64bit platforms
Date: Tue, 05 Mar 2019 22:01:39 +0000
Message-ID: <54625.rc262709526@nixpkgs.nixlore.dev>
In-Reply-To: <54625.patch.e51a8402597b@nixpkgs.nixlore.dev>
References: <54625@nixpkgs.nixlore.dev> <54625.patch.e51a8402597b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54625#discussion_r262709526
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -8,13 +8,15 @@ let
>  
>    efi = config.boot.loader.efi;
>  
> -  realGrub = if cfg.version == 1 then pkgs.grub
> -    else if cfg.zfsSupport then pkgs.grub2.override { zfsSupport = true; }
> +  targetPkgs = if cfg.forcei686 then pkgs.pkgsi686Linux else pkgs;

This is okay - although maybe a comment saying what this is would be more clear.
