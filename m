From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] uboot: add support for the ODROID-C2
Date: Fri, 06 Dec 2019 02:26:41 +0000
Message-ID: <75069.rc354640749@nixpkgs.nixlore.dev>
In-Reply-To: <75069.patch.7486e0ad2630@nixpkgs.nixlore.dev>
References: <75069@nixpkgs.nixlore.dev> <75069.patch.7486e0ad2630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75069#discussion_r354640749
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -163,6 +163,51 @@ in {
> [...]
> +  # dd if=u-boot.gxbb of=<device> conv=fsync bs=512 seek=97
> +  ubootOdroidC2 = let
> +    firmwareBlobs = fetchFromGitHub {
> +      owner = "armbian";
> +      repo = "odroidc2-blobs";
> +      rev = "47c5aac4bcac6f067cebe76e41fb9924d45b429c";
> +      sha256 = "1ns0a130yxnxysia8c3q2fgyjp9k0nkr689dxk88qh2vnibgchnp";
> +    };

This is unfree, and assumed to be redistributable firmware.

```diff
       sha256 = "1ns0a130yxnxysia8c3q2fgyjp9k0nkr689dxk88qh2vnibgchnp";
+      meta.license = lib.licenses.unfreeRedistributableFirmware;
     };
```
