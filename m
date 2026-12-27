From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add PKCS#11 support for LUKS unlocking
Date: Sun, 27 Dec 2026 05:35:53 +0000
Message-ID: <607101.rc5064698812@nixpkgs.nixlore.dev>
In-Reply-To: <607101.rc5057091324@nixpkgs.nixlore.dev>
References: <607101@nixpkgs.nixlore.dev> <607101.rc5057091324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101#discussion_r5064698812
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

You're right, the upstream generators already provided `cryptsetup-pre.target` (<https://github.com/systemd/systemd/pull/24648#issuecomment-1255944611>) we were able to use of in order to hook our logic. We however kept the drop-ins only for `debug = true`. Done.
