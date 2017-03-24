From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5ct: 0.24 -> 0.30
Date: Fri, 24 Mar 2017 02:50:52 +0000
Message-ID: <23333.rc107826330@nixpkgs.nixlore.dev>
In-Reply-To: <23333.patch.53a402120115@nixpkgs.nixlore.dev>
References: <23333@nixpkgs.nixlore.dev> <23333.patch.53a402120115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23333#discussion_r107826330
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qt5ct/default.nix b/pkgs/tools/misc/qt5ct/default.nix
> @@ -2,22 +2,22 @@
> [...]
>    preConfigure = ''
> -    qmakeFlags="$qmakeFlags PLUGINDIR=$out/lib/qt5/plugins/platformthemes/"
> +    qmakeFlags="$qmakeFlags PLUGINDIR=$out/lib/qt5/plugins"
>    '';
>  
>    preFixup = ''
> -    wrapQtProgram $out/bin/qt5ct
> +    wrapQtProgram $out/bin/qt5ct --set QT_QPA_PLATFORMTHEME qt5ct

This environment variable should be set in your user environment (e.g. through .xprofile) so that it affects all Qt applications. Setting it in the wrapper seems liable to just confuse people when it has no external effect.
