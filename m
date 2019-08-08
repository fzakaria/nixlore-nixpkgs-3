From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.qt5.qtbase: fix build
Date: Thu, 08 Aug 2019 18:07:41 +0000
Message-ID: <66335.rc312172754@nixpkgs.nixlore.dev>
In-Reply-To: <66335.rc312165679@nixpkgs.nixlore.dev>
References: <66335@nixpkgs.nixlore.dev> <66335.rc312165679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66335#discussion_r312172754
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -146,6 +146,11 @@ stdenv.mkDerivation {
>              sed -i mkspecs/common/linux.conf \
>                  -e "/^QMAKE_INCDIR_OPENGL/ s|$|${libGL.dev or libGL}/include|" \
>                  -e "/^QMAKE_LIBDIR_OPENGL/ s|$|${libGL.out}/lib|"
> +          '' +
> +        lib.optionalString (!stdenv.hostPlatform.isx86_64)

`stdenv.hostPlatform.isx86_32` looks good to me.
