From: "mamueller" <mamueller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Fri, 29 May 2020 15:26:04 +0000
Message-ID: <67338.rc432561842@nixpkgs.nixlore.dev>
In-Reply-To: <67338.rc432241685@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.rc432241685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r432561842
X-GitHub-Login: mamueller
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

I have used the rm version, since I had trouble using pytest (which I tried first).
I observed some very strange behavior that I could not understand at all:
When I used nix-shell --pure the pytest was working but with nix-build they never got further than starting to collect. I could not see the actual error message. 
This is the reason I switched to unittest.
This is very esoteric and for my further endeavors in the nix world I would be very happy to get a clue what exactly is different in the nix-shell env. I have hunted for shell variables but could not explain the different outcome.
