From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove uses of crossConfig and add strictDeps
Date: Tue, 15 May 2018 18:22:25 +0000
Message-ID: <40539.rc188388605@nixpkgs.nixlore.dev>
In-Reply-To: <40539.patch.330ca731e88e@nixpkgs.nixlore.dev>
References: <40539@nixpkgs.nixlore.dev> <40539.patch.330ca731e88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40539#discussion_r188388605
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -80,19 +80,23 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DCMAKE_C_COMPILER=${stdenv.cc.targetPrefix}cc"
> +    "-DCMAKE_AR=${getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar"
> +    "-DCMAKE_RANLIB=${getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ranlib"
> +    "-DCMAKE_STRIP=${getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}strip"
> +   ] ++ (if useSharedLibraries then [ "--no-system-jsoncpp" "--system-libs" ] else [ "--no-system-libs" ]) # FIXME: cleanup
> +     ++ optional (useQt4 || withQt5) "--qt-gui"
> +     ++ ["--"]
> +     ++ optionals (!useNcurses) [ "-DBUILD_CursesDialog=OFF" ];

This seems to break native building of cmake: https://hydra.nixos.org/build/74265837/nixlog/1 .

Can someone take a look at this? Lots of things dep on cmake! :)
