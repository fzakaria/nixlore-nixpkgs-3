From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: add support for memtest86 EFI app
Date: Mon, 06 May 2019 17:29:44 +0000
Message-ID: <61036.rc281280945@nixpkgs.nixlore.dev>
In-Reply-To: <61036.patch.d88d675051db@nixpkgs.nixlore.dev>
References: <61036@nixpkgs.nixlore.dev> <61036.patch.d88d675051db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61036#discussion_r281280945
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -25,6 +25,8 @@ let
>      inherit (cfg) consoleMode;
>  
>      inherit (efi) efiSysMountPoint canTouchEfiVariables;
> +
> +    memtest86 = if cfg.memtest86.enable then pkgs.memtest86-efi else "";

If someone try to enable it anyway with `allowUnfree = false` it will bring `memtest86-efi` into scope but the next nixos-rebuild should fail to eval with a clear enough error message. So it works as intended.

EDIT: `virtualisation.virtualbox.host.enableExtensionPack` [does it in a similar fashion](https://github.com/NixOS/nixpkgs/blob/release-19.03/nixos/modules/virtualisation/virtualbox-host.nix#L10).
