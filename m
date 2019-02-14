From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Thu, 14 Feb 2019 21:36:28 +0000
Message-ID: <51733.rc257022314@nixpkgs.nixlore.dev>
In-Reply-To: <51733.rc256977881@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.rc256977881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r257022314
X-GitHub-Login: averelld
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

This ldconfig patch is just a bug, and should probably be always applied, but that might break other things and would be a huge rebuild. But the linked glibc issue on sourceware might someday be looked at, so that might solve itself in the future.
