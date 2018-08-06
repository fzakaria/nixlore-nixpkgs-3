From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Mon, 06 Aug 2018 14:00:03 +0000
Message-ID: <29441.rc207901043@nixpkgs.nixlore.dev>
In-Reply-To: <29441.patch.8c83ba03867e@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev> <29441.patch.8c83ba03867e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#discussion_r207901043
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -383,15 +484,9 @@ in
> [...]
>                  gracePeriod = mkOption {
> -                  default = 2;
> +                  default = 10;
>                    type = types.int;
> -                  description = "Time in seconds to wait before attempting to find the Yubikey.";
> -                };
> -
> -                ramfsMountPoint = mkOption {

Please add a release-note about the removal of `boot.initrd.luks.devices.<name?>.yubikey.ramfsMountPoint`, and the expected upgrade path for a user that previously used this option.
