From: "ltavard" <ltavard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cdo: init at 1.7.2
Date: Wed, 28 Jun 2017 12:50:47 +0000
Message-ID: <22496.rc124531232@nixpkgs.nixlore.dev>
In-Reply-To: <22496.rc122570376@nixpkgs.nixlore.dev>
References: <22496@nixpkgs.nixlore.dev> <22496.rc122570376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22496#discussion_r124531232
X-GitHub-Login: ltavard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cdo/default.nix b/pkgs/development/libraries/cdo/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> + # Configure phase 
> + configureFlags = [
> +   "--with-netcdf=${netcdf}" "--with-hdf5=${hdf5}"]
> +   ++ stdenv.lib.optional (enable_cdi_lib) "--enable-cdi-lib"
> +   ++ stdenv.lib.optional (enable_all_static) "--enable-all-static"
> +   ++ stdenv.lib.optional (enable_cxx) "--enable-cxx"

Sorry for this,
I have just pushed the new version
