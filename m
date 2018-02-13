From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 13 Feb 2018 16:59:06 +0000
Message-ID: <34645.rc167931242@nixpkgs.nixlore.dev>
In-Reply-To: <34645.patch.37c2ac90e681@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.patch.37c2ac90e681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r167931242
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -83,11 +83,25 @@ stdenv.mkDerivation rec {
> [...]
>      ++ (if useSharedLibraries then [ "--no-system-jsoncpp" "--system-libs" ] else [ "--no-system-libs" ]) # FIXME: cleanup
>      ++ optional (useQt4 || withQt5) "--qt-gui"
> -    ++ optionals (!useNcurses) [ "--" "-DBUILD_CursesDialog=OFF" ];
> +    ++ ["--"]
> +    ++ optionals (!useNcurses) [ "-DBUILD_CursesDialog=OFF" ]
> +    ++ optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +      "-DCMAKE_CXX_COMPILER=${stdenv.cc.targetPrefix}g++"
> +      "-DCMAKE_C_COMPILER=${stdenv.cc.targetPrefix}gcc"

don't force gcc
