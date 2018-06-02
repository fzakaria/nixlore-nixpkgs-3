From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP fwupd: 1.0.5 -> 1.1.0
Date: Sat, 02 Jun 2018 15:52:30 +0000
Message-ID: <39792.rc192563029@nixpkgs.nixlore.dev>
In-Reply-To: <39792.rc191992014@nixpkgs.nixlore.dev>
References: <39792@nixpkgs.nixlore.dev> <39792.rc191992014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39792#discussion_r192563029
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -71,6 +71,13 @@ in {
>            BlacklistPlugins=${lib.concatStringsSep ";" cfg.blacklistPlugins}
>          '';
>        };
> +      "fwupd/uefi.conf" = {
> +        source = pkgs.writeText "uefi.conf" ''
> +          [uefi]
> +          OverrideESPMountPoint=/boot

Done :)
