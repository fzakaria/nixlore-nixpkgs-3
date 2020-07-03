From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub: Add `boot.loader.grub.extraGrubInstallArgs` option
Date: Fri, 03 Jul 2020 02:55:55 +0000
Message-ID: <85895.rc449351799@nixpkgs.nixlore.dev>
In-Reply-To: <85895.rc440251339@nixpkgs.nixlore.dev>
References: <85895@nixpkgs.nixlore.dev> <85895.rc440251339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85895#discussion_r449351799
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -60,6 +60,7 @@ let
>        inherit (efi) canTouchEfiVariables;
>        inherit (cfg)
>          version extraConfig extraPerEntryConfig extraEntries forceInstall useOSProber
> +        extraGrubInstallArgs

I need to optimise for a clean, minimal diff here, as I need to cherry-pick this into various projects / backports and need to avoid merge conflicts.

If we want to do extra grouping, I think it should be done in a separate PR.
