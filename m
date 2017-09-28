From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtbase: fix darwin build so qtdeclarative can build
Date: Thu, 28 Sep 2017 07:43:27 +0000
Message-ID: <29812.rc141546279@nixpkgs.nixlore.dev>
In-Reply-To: <29812.rc141265159@nixpkgs.nixlore.dev>
References: <29812@nixpkgs.nixlore.dev> <29812.rc141265159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29812#discussion_r141546279
X-GitHub-Login: periklis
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

Oh thanks for clarifying this. I missed the `${darwin...}` substitutions.
