From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: Activate darwin build - Fixes #18194
Date: Wed, 09 Nov 2016 18:30:10 +0000
Message-ID: <20242.rc87249452@nixpkgs.nixlore.dev>
In-Reply-To: <20242.rc86942961@nixpkgs.nixlore.dev>
References: <20242@nixpkgs.nixlore.dev> <20242.rc86942961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20242#discussion_r87249452
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -20,14 +20,13 @@ composableDerivation.composableDerivation {} (fixed: rec {
>  
>    hardeningDisable = [ "format" ];
>  
> -  # Don't use optimization for gcc >= 4.3. That's said to be causing segfaults.
>    # Unset CC and CXX as they confuse libtool.
> -  preConfigure = "export CFLAGS=-O0 CXXFLAGS=-O0; unset CC CXX";

The commit that introduced the changes has an explanation https://github.com/NixOS/nixpkgs/commit/b3d33d398c23295d10cf79448e549a034b6d619e

/cc @benley
