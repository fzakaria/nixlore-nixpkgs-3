From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: Activate darwin build - Fixes #18194
Date: Tue, 08 Nov 2016 08:51:44 +0000
Message-ID: <20242.rc86945545@nixpkgs.nixlore.dev>
In-Reply-To: <20242.rc86942961@nixpkgs.nixlore.dev>
References: <20242@nixpkgs.nixlore.dev> <20242.rc86942961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20242#discussion_r86945545
X-GitHub-Login: knedlsepp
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

I did remove the no-optimization flags, because I didn't think they were necessary. "-O0" probably decreases performance quite a bit. They are not necessary for homebrew on OS X: https://github.com/Homebrew/homebrew-core/blob/master/Formula/gdal.rb and the initial reason to add those flags "Don't use optimization for gcc >= 4.3. That's said to be causing segfaults." I quite doubt. I did a quick test of the binaries and for what it's worth they seemed to work fine for me.
