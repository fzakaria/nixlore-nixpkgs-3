From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Fri, 10 Aug 2018 03:43:23 +0000
Message-ID: <44621.rc209137895@nixpkgs.nixlore.dev>
In-Reply-To: <44621.rc208992378@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.rc208992378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r209137895
X-GitHub-Login: dezgeg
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

Yeah, exactly, derivations using `nativeBuildInputs` that aren't inside a `callPackage` are broken when cross-compiling and need this `nativeBuildInputs = with buildPackages; [ ... ];` dance.

I think the solution would be have something like `callPackagesInline` that instead of a path to a Nix expression takes the Nix expression directly. So this would become something like:

````
system.build.sdImage = pkgs.callPackageInline ({ stdenv, dosfstools, e2fsprogs, mtools, libfaketime, utillinux }: 
      name = config.sdImage.imageName;

      nativeBuildInputs = [ dosfstools e2fsprogs mtools libfaketime utillinux ];
      /* and so on */
}):
