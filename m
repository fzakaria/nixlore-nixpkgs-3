From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/hardware/all-firmware: add enableAllUnfreeFirmware
Date: Sun, 07 May 2017 06:37:22 +0000
Message-ID: <25567.rc115135351@nixpkgs.nixlore.dev>
In-Reply-To: <25567.patch.b2f36580e0ae@nixpkgs.nixlore.dev>
References: <25567@nixpkgs.nixlore.dev> <25567.patch.b2f36580e0ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25567#discussion_r115135351
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
> @@ -12,7 +12,14 @@ with lib;
>        default = false;
>        type = types.bool;
>        description = ''
> -        Turn on this option if you want to enable all the firmware shipped in linux-firmware.
> +        Turn on this option if you want to enable all the firmware shipped in linux-firmware. For unfree firmware, see <literal>hardware.enableAllUnfreeFirmware</literal>.
> +      '';
> +    };
> +    hardware.enableAllUnfreeFirmware = mkOption {

Would it not been possible to just check if allowUnfree was true?
