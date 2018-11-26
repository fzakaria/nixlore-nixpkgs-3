From: "tathougies" <tathougies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgpg-error: Enable Aarch32 support for musl
Date: Mon, 26 Nov 2018 19:13:50 +0000
Message-ID: <51013.rc236389512@nixpkgs.nixlore.dev>
In-Reply-To: <51013.rc236388341@nixpkgs.nixlore.dev>
References: <51013@nixpkgs.nixlore.dev> <51013.rc236388341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51013#discussion_r236389512
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpg-error/default.nix b/pkgs/development/libraries/libgpg-error/default.nix
> @@ -28,8 +28,11 @@ in stdenv.mkDerivation (rec {
>      sed '/BUILD_TIMESTAMP=/s/=.*/=1970-01-01T00:01+0000/' -i ./configure
>    '' + lib.optionalString (stdenv.hostPlatform.isAarch32 && stdenv.buildPlatform != stdenv.hostPlatform) ''
>      ln -s lock-obj-pub.arm-unknown-linux-gnueabi.h src/syscfg/lock-obj-pub.linux-gnueabihf.h
> -  '' + lib.optionalString stdenv.hostPlatform.isMusl ''
> +  '' + lib.optionalString (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isMusl) ''

It is unused. The configure script only includes the header for the arch being built.
