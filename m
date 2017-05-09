From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardware: add enableRedistributalFirmware
Date: Tue, 09 May 2017 13:59:57 +0000
Message-ID: <25636.rc115496499@nixpkgs.nixlore.dev>
In-Reply-To: <25636.patch.05aa80c06ab4@nixpkgs.nixlore.dev>
References: <25636@nixpkgs.nixlore.dev> <25636.patch.05aa80c06ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25636#discussion_r115496499
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
> @@ -12,7 +14,15 @@ with lib;
> [...]
>        type = types.bool;
>        description = ''
> -        Turn on this option if you want to enable all the firmware shipped in linux-firmware.
> +        Turn on this option if you want to enable all the firmware.
> +      '';
> +    };
> +
> +    hardware.enableAllRedistributalFirmware = mkOption {

I’d change the name to `RedistributableFirmware`.
