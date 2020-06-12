From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Fri, 12 Jun 2020 16:33:48 +0000
Message-ID: <67338.rc439525104@nixpkgs.nixlore.dev>
In-Reply-To: <67338.rc438972778@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.rc438972778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r439525104
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -26,21 +39,30 @@ buildPythonPackage rec {
> [...]
> -  HDF5_DIR = lib.getDev hdf5;
> -  NETCDF4_DIR=netcdf;
> -  CURL_DIR=curl.dev;
> -  JPEG_DIR=libjpeg.dev;
> +  HDF5_DIR= lib.getDev hdf5;
> +  NETCDF4_DIR="${netcdf}";
> +  CURL_DIR="${curl.dev}";
> +  JPEG_DIR="${libjpeg.dev}";

@mamueller 
Regarding your questions:

1. There are couple linters that could help. `nixpkgs-fmt` is one of the most promising ones. There are several other ones: https://github.com/nix-community/nixpkgs-fmt#formatters
Note that if will format whole file at the time, which may hinder the review process if you mix functional changes with style changes. A typical solution to that is to format the original file in a first commit and then introduce functional changes in subsequent separate commits. It is a bit too late to do that in this PR, but you could try this in the future.

2. Usually commits are supposed to have one specific idea for a change that is well described in the commit message. So if a PR contains several separate changes, we usually ask for them to be in separate commits. In case of this PR there is only one change  (adding mpi support to pythonPackages.netcdf4), so we might just squash everything on merge for you. If you are unsure what to do, look around at other peoples contributions, see what they do.
