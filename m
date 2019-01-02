From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 03:15:13 +0000
Message-ID: <53064.rc244657742@nixpkgs.nixlore.dev>
In-Reply-To: <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244657742
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -58,15 +63,22 @@ stdenv.mkDerivation (edk2.setup projectDscPath {
> [...]
> -  buildPhase = if stdenv.isAarch64 then ''
> -      build -n $NIX_BUILD_CORES
> -    '' else if seabios == null then ''
> -      build -n $NIX_BUILD_CORES ${lib.optionalString secureBoot "-DSECURE_BOOT_ENABLE=TRUE"}
> -    '' else ''
> -      build -n $NIX_BUILD_CORES -D CSM_ENABLE -D FD_SIZE_2MB ${lib.optionalString secureBoot "-DSECURE_BOOT_ENABLE=TRUE"}
> -    '';
> +  buildPhase = lib.optionalString crossCompiling ''

Can more of this become unconditional?
