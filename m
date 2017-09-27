From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtbase: fix darwin build so qtdeclarative can build
Date: Wed, 27 Sep 2017 20:40:38 +0000
Message-ID: <29812.rc141461745@nixpkgs.nixlore.dev>
In-Reply-To: <29812.rc141265159@nixpkgs.nixlore.dev>
References: <29812@nixpkgs.nixlore.dev> <29812.rc141265159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29812#discussion_r141461745
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.9/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.9/qtbase/default.nix
> @@ -110,10 +110,10 @@ stdenv.mkDerivation {
> [...]
> -      sed -i '3,$d' ./mkspecs/features/mac/default_pre.prf
> -      sed -i '27,$d' ./mkspecs/features/mac/default_post.prf
> -      sed -i '1,$d' ./mkspecs/features/mac/sdk.prf
> -      sed -i 's/QMAKE_LFLAGS_RPATH      = -Wl,-rpath,/QMAKE_LFLAGS_RPATH      =/' ./mkspecs/common/mac.conf
> +          substituteInPlace ./mkspecs/common/mac.conf \
> +              --replace "/System/Library/Frameworks/OpenGL.framework/" "${darwin.apple_sdk.frameworks.OpenGL}/Library/Frameworks/OpenGL.framework/"
> +          substituteInPlace ./mkspecs/common/mac.conf \
> +              --replace "/System/Library/Frameworks/AGL.framework/" "${darwin.apple_sdk.frameworks.AGL}/Library/Frameworks/AGL.framework/"

don't think so, but I think replacing paths like this preferable since it doesn't break as easily as a patch
