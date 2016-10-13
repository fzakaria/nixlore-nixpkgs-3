From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: disable python support on darwin
Date: Thu, 13 Oct 2016 08:16:17 +0000
Message-ID: <19474.rc83163608@nixpkgs.nixlore.dev>
In-Reply-To: <19474.patch.5368a7920c7d@nixpkgs.nixlore.dev>
References: <19474@nixpkgs.nixlore.dev> <19474.patch.5368a7920c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19474#discussion_r83163608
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

Could you change this to `true` and pass `pythonSupport = !stdenv.isDarwin;` in `all-packages.nix`. In `python-packages.nix` we override `gdal` to use the version of the Python interpreter that specific set is build for. Those builds should fail and not silently build without Python.
