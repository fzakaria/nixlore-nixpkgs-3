From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP fwupd: 1.0.5 -> 1.1.0
Date: Thu, 31 May 2018 05:25:15 +0000
Message-ID: <39792.rc191992014@nixpkgs.nixlore.dev>
In-Reply-To: <39792.patch.08547ff642c9@nixpkgs.nixlore.dev>
References: <39792@nixpkgs.nixlore.dev> <39792.patch.08547ff642c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39792#discussion_r191992014
X-GitHub-Login: peterhoeg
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

The mount point is configurable on nixos so instead of being statically set, it should be:
```
OverrideESPMountPoint=${config.boot.loader.efi.efiSysMountPoint}
```
