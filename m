From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: virtualisation: Add option to allow EFI firmware to be mutable
Date: Wed, 30 Dec 2026 11:12:27 +0000
Message-ID: <589753.rc5097317537@nixpkgs.nixlore.dev>
In-Reply-To: <589753.patch.5750374c090f@nixpkgs.nixlore.dev>
References: <589753@nixpkgs.nixlore.dev> <589753.patch.5750374c090f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589753#discussion_r5097317537
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230111227.70VoFVwBELwn8CEZvaOWYH8oW40VlZkBO5K_8NIgMgs@z>

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -225,6 +225,12 @@ let
>        }
>          chmod 0644 "$NIX_EFI_VARS"
>        fi
> +
> +      ${lib.optionalString cfg.efi.mutableFirmware ''
> +        NIX_EFI_FIRMWARE=$(readlink -f "''${NIX_EFI_FIRMWARE:-${config.system.name}-efi-fw.fd}")
> +        cp ${cfg.efi.firmware} "$NIX_EFI_FIRMWARE"
> +        chmod 0644 "$NIX_EFI_FIRMWARE"

This writes the firmware on every cold boot, and so your mutations in test will be wiped on shutdown/startup.

The write should be guarded, as done with NIX_EFI_VARS above.

```suggestion
        NIX_EFI_FIRMWARE=$(readlink -f "''${NIX_EFI_FIRMWARE:-${config.system.name}-efi-fw.fd}")
        if ! test -e "$NIX_EFI_FIRMWARE"; then
          cp ${cfg.efi.firmware} "$NIX_EFI_FIRMWARE"
          chmod 0644 "$NIX_EFI_FIRMWARE"
        fi
```
