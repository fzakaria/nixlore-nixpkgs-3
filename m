From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib, treewide: Add `*Platform.extensions` and use it where possible
Date: Wed, 13 Sep 2017 18:04:00 +0000
Message-ID: <29282.rc138695349@nixpkgs.nixlore.dev>
In-Reply-To: <29282.patch.5aec3f96a268@nixpkgs.nixlore.dev>
References: <29282@nixpkgs.nixlore.dev> <29282.patch.5aec3f96a268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29282#discussion_r138695349
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Wand/default.nix b/pkgs/development/python-modules/Wand/default.nix
> @@ -7,12 +7,12 @@
> [...]
> -, sharedLibraryExtension
>  }:
>  
>  let
> -  magick_wand_library = "${imagemagick}/lib/libMagickWand-6.Q16${sharedLibraryExtension}";
> -  imagemagick_library = "${imagemagick}/lib/libMagickCore-6.Q16${sharedLibraryExtension}";
> +  soext = stdenv.hostPlatform.extensions.sharedLibrary;
> +  magick_wand_library = "${imagemagick}/lib/libMagickWand-6.Q16${soext}";

These aren't equivalent; `sharedLibraryExtension` had a dot in it, whereas `soext` doesn't.
