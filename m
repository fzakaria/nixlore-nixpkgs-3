From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Fri, 29 May 2020 03:53:36 +0000
Message-ID: <67338.rc432241685@nixpkgs.nixlore.dev>
In-Reply-To: <67338.patch.60b0d15d72fe@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.patch.60b0d15d72fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r432241685
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/skipDapTest.patch b/pkgs/development/python-modules/netcdf4/skipDapTest.patch
> @@ -0,0 +1,60 @@
> [...]
> ++ netCDF4/_netCDF4.c
> +  netCDF4/_netCDF4.pyx
> +  netCDF4/utils.py
> +  netCDF4.egg-info/PKG-INFO
> +Only in netCDF4-1.5.3.new: nix_run_setup
> +Only in netCDF4-1.5.3.new/test: __pycache__
> +diff -cr netCDF4-1.5.3/test/tst_dap.py netCDF4-1.5.3.new/test/tst_dap.py
> +*** netCDF4-1.5.3/test/tst_dap.py	2019-10-21 18:38:12.000000000 +0200

This patch is messy. Please remove it. You probably should be able to achieve the same effect with "rm test/tst_dap.py". Would be better to switch to `pytestCheckHook` and put those in `disabledTests`.
