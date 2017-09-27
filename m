From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5, plasma-5: Make 'bin' output the first one
Date: Wed, 27 Sep 2017 11:25:04 +0000
Message-ID: <29827.rc141314357@nixpkgs.nixlore.dev>
In-Reply-To: <29827.patch.988e43876fd9@nixpkgs.nixlore.dev>
References: <29827@nixpkgs.nixlore.dev> <29827.patch.988e43876fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29827#discussion_r141314357
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/qgo/default.nix b/pkgs/games/qgo/default.nix
> @@ -43,6 +43,6 @@ stdenv.mkDerivation rec {
>      # libQt5XcbQpa is a platform plugin dependency and doesn't get linked
>      patchelf --add-needed libQt5XcbQpa.so.5 $out/bin/qgo
>      wrapProgram $out/bin/qgo \
> -      --set QT_QPA_PLATFORM_PLUGIN_PATH "${qt56.qtbase}/lib/qt-5.6/plugins/platforms/"
> +      --set QT_QPA_PLATFORM_PLUGIN_PATH "${stdenv.lib.getLib qt56.qtbase}/lib/qt-5.6/plugins/platforms/"

This should be `${stdenv.lib.getBin qt56.qtbase}/$qtPluginPrefix/platforms/`. The plugins are installed in `bin` because they are not exactly libraries and they need to be installed alongside any executables anyway.
