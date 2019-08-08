From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.qt5.qtbase: fix build
Date: Thu, 08 Aug 2019 17:52:31 +0000
Message-ID: <66335.rc312165679@nixpkgs.nixlore.dev>
In-Reply-To: <66335.patch.658ffb06d6e1@nixpkgs.nixlore.dev>
References: <66335@nixpkgs.nixlore.dev> <66335.patch.658ffb06d6e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66335#discussion_r312165679
X-GitHub-Login: veprbl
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

Probably should use `isx86_32` and also check that `stdenv.cc.isGnu`
