From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagej: init at 150
Date: Mon, 01 May 2017 17:03:34 +0000
Message-ID: <25249.rc114155751@nixpkgs.nixlore.dev>
In-Reply-To: <25249.rc114149969@nixpkgs.nixlore.dev>
References: <25249@nixpkgs.nixlore.dev> <25249.rc114149969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25249#discussion_r114155751
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14197,6 +14197,8 @@ with pkgs;
>      inherit (perlPackages.override { pkgs = pkgs // { imagemagick = imagemagickBig;}; }) PerlMagick;
>    };
>  
> +  imagej = callPackage ../applications/graphics/imagej { };

Even worse, the actual package will not have `meta` attached to it.
