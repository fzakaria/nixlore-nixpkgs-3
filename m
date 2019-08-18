From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Make all usage of python2Packages explicit
Date: Sun, 18 Aug 2019 11:26:30 +0000
Message-ID: <61142.rc314980849@nixpkgs.nixlore.dev>
In-Reply-To: <61142.patch.e23256d5d627@nixpkgs.nixlore.dev>
References: <61142@nixpkgs.nixlore.dev> <61142.patch.e23256d5d627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61142#discussion_r314980849
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10508,7 +10512,9 @@ in
>  
>    grab-site = callPackage ../tools/backup/grab-site { };
>  
> -  grib-api = callPackage ../development/libraries/grib-api { };
> +  grib-api = callPackage ../development/libraries/grib-api {
> +    pythonPackages = python2Packages;
> +  };

No, this package uses polymorphism.
