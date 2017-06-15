From: "ltavard" <ltavard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cdo: init at 1.7.2
Date: Thu, 15 Jun 2017 07:19:45 +0000
Message-ID: <22496.rc122134640@nixpkgs.nixlore.dev>
In-Reply-To: <22496.rc122041488@nixpkgs.nixlore.dev>
References: <22496@nixpkgs.nixlore.dev> <22496.rc122041488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22496#discussion_r122134640
X-GitHub-Login: ltavard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cdo/default.nix b/pkgs/development/libraries/cdo/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchurl, curl, hdf5, netcdf
> +, enable_cdi_lib ? false    # build, install and link to a CDI library [default=no]
> +, enable_all_static ? false # build a completely statically linked CDO binary  [default=no]
> +, enable_cxx ? false        # Use CXX as default compiler [default=no]
> +, with_gnu_ld ? false       # assume the C compiler uses GNU ld [default=no]

Thanks for the comment, after testing it's not necessary. So I deleted the option
