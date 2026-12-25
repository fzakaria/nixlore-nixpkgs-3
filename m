From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add PKCS#11 support for LUKS unlocking
Date: Fri, 25 Dec 2026 20:53:57 +0000
Message-ID: <607101.rc5057091324@nixpkgs.nixlore.dev>
In-Reply-To: <607101.patch.68ad8d18d444@nixpkgs.nixlore.dev>
References: <607101@nixpkgs.nixlore.dev> <607101.patch.68ad8d18d444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101#discussion_r5057091324
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225205357.wYdDMUfM0LJaP26UVBQDoCiVw0DFLxl8H0bbe6kHCVU@z>

> diff --git a/nixos/modules/system/boot/systemd/pkcs11.nix b/nixos/modules/system/boot/systemd/pkcs11.nix
> @@ -0,0 +1,78 @@
> [...]
> +  openscModule = "${pkgs.opensc}/lib/opensc-pkcs11.so";
> +
> +  # Only configure cryptsetup services that use PKCS#11.
> +  pkcs11Devices = lib.filterAttrs (
> +    _: device: lib.any (lib.hasPrefix "pkcs11-uri=") device.crypttabExtraOpts
> +  ) config.boot.initrd.luks.devices;
> +
> +  cryptsetupServices = lib.mapAttrs' (

Why is this needed all? Is this an upstream bug? I would expect the upstream generator to produce the necessary dependencies itself. If not, that seems like a bug; and if upstream doesn't consider that a bug, then we should understand why, because we may not need it either.
