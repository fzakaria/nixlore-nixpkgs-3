From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cdo: init at 1.7.2
Date: Sat, 17 Jun 2017 15:03:58 +0000
Message-ID: <22496.rc122570376@nixpkgs.nixlore.dev>
In-Reply-To: <22496.patch.cc916873af4a@nixpkgs.nixlore.dev>
References: <22496@nixpkgs.nixlore.dev> <22496.patch.cc916873af4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22496#discussion_r122570376
X-GitHub-Login: joachifm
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

Syntax error here, missing list terminator.
