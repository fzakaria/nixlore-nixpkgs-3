From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable more X libraries for no-x-libs options
Date: Sun, 11 Nov 2018 19:12:30 +0000
Message-ID: <50240.rc232500562@nixpkgs.nixlore.dev>
In-Reply-To: <50240.patch.a91cb07f46cf@nixpkgs.nixlore.dev>
References: <50240@nixpkgs.nixlore.dev> <50240.patch.a91cb07f46cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50240#discussion_r232500562
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -27,6 +27,11 @@ with lib;
>      fonts.fontconfig.enable = false;
>  
>      nixpkgs.overlays = singleton (const (super: {
> +      cairo = super.cairo.override { glSupport = false; };
> +      libdevil = super.libdevil.override { libGL = null; libX11 = null; };
> +      gnupg22 = super.gnupg22.override { guiSupport = false; };

See https://github.com/NixOS/nixpkgs/pull/49270
