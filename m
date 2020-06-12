From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Fri, 12 Jun 2020 16:20:19 +0000
Message-ID: <67338.rc439518254@nixpkgs.nixlore.dev>
In-Reply-To: <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r439518254
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -26,21 +40,29 @@ buildPythonPackage rec {
> [...]
>    # Variables used to configure the build process
>    USE_NCCONFIG="0";
>    HDF5_DIR = lib.getDev hdf5;
> -  NETCDF4_DIR=netcdf;
> -  CURL_DIR=curl.dev;
> -  JPEG_DIR=libjpeg.dev;
> +  NETCDF4_DIR="${netcdf}";
> +  CURL_DIR="${curl.dev}";

```suggestion
  CURL_DIR=curl.dev;
```
