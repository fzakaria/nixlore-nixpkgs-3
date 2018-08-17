From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Fri, 17 Aug 2018 22:21:00 +0000
Message-ID: <44621.rc211045240@nixpkgs.nixlore.dev>
In-Reply-To: <44621.patch.6db253a06f53@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.patch.6db253a06f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r211045240
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
> @@ -94,10 +93,10 @@ in
>  
>      sdImage.storePaths = [ config.system.build.toplevel ];
>  
> -    system.build.sdImage = pkgs.stdenv.mkDerivation {
> +    system.build.sdImage = pkgs.callPackage ({ stdenv, dosfstools, e2fsprogs, mtools, libfaketime, utillinux }: stdenv.mkDerivation {

Consider moving the package function to a separate let name. I think it would clear up the code a bit due to `callPackage ... {}`.
