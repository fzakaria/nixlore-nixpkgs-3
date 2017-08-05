From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QT5.6: Fixes compile error with wrong LD env variable
Date: Sat, 05 Aug 2017 10:09:13 +0000
Message-ID: <27940.rc131519323@nixpkgs.nixlore.dev>
In-Reply-To: <27940.patch.0053bf6d4724@nixpkgs.nixlore.dev>
References: <27940@nixpkgs.nixlore.dev> <27940.patch.0053bf6d4724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27940#discussion_r131519323
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.6/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.6/qtbase/default.nix
> @@ -103,6 +103,8 @@ stdenv.mkDerivation {
>    preConfigure = ''
>      export LD_LIBRARY_PATH="$PWD/lib:$PWD/plugins/platforms:$LD_LIBRARY_PATH"
>      export MAKEFLAGS=-j$NIX_BUILD_CORES
> +    // We need to set LD to GCC or otherwise we get nasty compile errors
> +    export LD=$GCC

This shoukd be $CC otherwise this will break with `clang`
