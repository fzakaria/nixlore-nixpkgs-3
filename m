From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: fix Darwin build for 5.9.2
Date: Sun, 15 Oct 2017 18:21:58 +0000
Message-ID: <30404.rc144727280@nixpkgs.nixlore.dev>
In-Reply-To: <30404.patch.c800d574bfc5@nixpkgs.nixlore.dev>
References: <30404@nixpkgs.nixlore.dev> <30404.patch.c800d574bfc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30404#discussion_r144727280
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.9/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.9/qtbase/default.nix
> @@ -114,6 +115,10 @@ stdenv.mkDerivation {
>                --replace "/System/Library/Frameworks/OpenGL.framework/" "${darwin.apple_sdk.frameworks.OpenGL}/Library/Frameworks/OpenGL.framework/"
>            substituteInPlace ./mkspecs/common/mac.conf \
>                --replace "/System/Library/Frameworks/AGL.framework/" "${darwin.apple_sdk.frameworks.AGL}/Library/Frameworks/AGL.framework/"
> +          substituteInPlace ./mkspecs/common/mac.conf \
> +              --replace "-framework OpenGL" "${darwin.apple_sdk.frameworks.OpenGL}/Library/Frameworks/OpenGL.framework/OpenGL"

this looks a little strange, `-framework Foo` should work correctly when it's added as a dependency.
