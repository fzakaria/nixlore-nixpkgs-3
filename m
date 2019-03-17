From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: build with meson
Date: Sun, 17 Mar 2019 06:41:50 +0000
Message-ID: <57773.rc266226412@nixpkgs.nixlore.dev>
In-Reply-To: <57773.rc266219228@nixpkgs.nixlore.dev>
References: <57773@nixpkgs.nixlore.dev> <57773.rc266219228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57773#discussion_r266226412
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdrm/default.nix b/pkgs/development/libraries/libdrm/default.nix
> @@ -25,13 +28,15 @@ stdenv.mkDerivation rec {
> [...]
>      "echo : \\\${ac_cv_func_clock_gettime=\'yes\'} > config.cache";
>  
> -  configureFlags = [ "--enable-install-test-programs" ]
> +  mesonFlags =
> +    [ "-Dinstall-test-programs=true" ]
>      ++ stdenv.lib.optionals (stdenv.isAarch32 || stdenv.isAarch64)
>        [ "--enable-tegra-experimental-api" "--enable-etnaviv-experimental-api" ]
> -    ++ stdenv.lib.optional stdenv.isDarwin "-C"

Not sure that the `clock_gettime` workaround is still useful (meson or no), may need some testing or investigation on that.
