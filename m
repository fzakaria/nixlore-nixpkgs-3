From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: disable python support on darwin
Date: Thu, 13 Oct 2016 08:20:05 +0000
Message-ID: <19474.rc83164162@nixpkgs.nixlore.dev>
In-Reply-To: <19474.rc83163608@nixpkgs.nixlore.dev>
References: <19474@nixpkgs.nixlore.dev> <19474.rc83163608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19474#discussion_r83164162
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -3,7 +3,8 @@
>  , libpng
>  , netcdf, hdf5 , curl
>  , netcdfSupport ? true
> - }:
> +, pythonSupport ? !stdenv.isDarwin
> +}:

actually, that won't make a difference, because we override the call. You can ignore my previous comment. :-)
