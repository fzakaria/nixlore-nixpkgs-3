From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Thu, 14 Feb 2019 19:27:10 +0000
Message-ID: <51733.rc256977881@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r256977881
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11817,6 +11817,13 @@ in
>  
>    nv-codec-headers = callPackage ../development/libraries/nv-codec-headers { };
>  
> +  nvidia-docker = callPackage ../applications/virtualization/nvidia-docker {
> +    inherit (linuxPackages) nvidia_x11;
> +    glibc = (glibc.overrideAttrs (oldAttrs: {
> +      patches = oldAttrs.patches ++ [ ../development/libraries/glibc/ldconfig-patchelf.patch ];

What's this patch for? Some comments would be appreciated. In any case you should move the apply of this patch inside the main nvidia-docker nix file, no need to do it here. Also no need to use `inherit (linuxPackages) nvidia_x11`, you can just take `linuxPackages` as an argument instead.
