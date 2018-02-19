From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use overlayfs by default for netboot and iso
Date: Mon, 19 Feb 2018 21:42:38 +0000
Message-ID: <35188.rc169176826@nixpkgs.nixlore.dev>
In-Reply-To: <35188.patch.0c20feb231eb@nixpkgs.nixlore.dev>
References: <35188@nixpkgs.nixlore.dev> <35188.patch.0c20feb231eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35188#discussion_r169176826
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -255,6 +255,10 @@ in
>        '';
>      };
>  
> +    isoImage.unionfs = mkEnableOption {

What would be the use case to still use `unionfs`?
