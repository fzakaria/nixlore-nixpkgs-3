From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Thu, 09 Aug 2018 16:16:49 +0000
Message-ID: <44621.rc208992378@nixpkgs.nixlore.dev>
In-Reply-To: <44621.patch.6db253a06f53@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.patch.6db253a06f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r208992378
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
> @@ -97,7 +96,7 @@ in
>      system.build.sdImage = pkgs.stdenv.mkDerivation {
>        name = config.sdImage.imageName;
>  
> -      buildInputs = with pkgs; [ dosfstools e2fsprogs mtools libfaketime utillinux ];
> +      nativeBuildInputs = with pkgs.buildPackages; [ dosfstools e2fsprogs mtools libfaketime utillinux ];

@dezgeg Actually, this `buildPackages` was necessary; not sure why. This isn't a `callPackage` expression, but I thought that using `pkgs.foo` in `nativeBuildInputs` would be the same as `pkgs.buildPackages.foo`. Yet, with the former you get the cross version.
