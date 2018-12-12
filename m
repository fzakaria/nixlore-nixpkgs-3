From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cool-retro-term: fix on darwin
Date: Wed, 12 Dec 2018 10:57:34 +0000
Message-ID: <51830.rc240967978@nixpkgs.nixlore.dev>
In-Reply-To: <51830.patch.7f82302b8ee7@nixpkgs.nixlore.dev>
References: <51830@nixpkgs.nixlore.dev> <51830.patch.7f82302b8ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51830#discussion_r240967978
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cool-retro-term/default.nix b/pkgs/applications/misc/cool-retro-term/default.nix
> @@ -16,15 +16,23 @@ stdenv.mkDerivation rec {
> [...]
>      rmdir $out/usr
> +  '' + stdenv.lib.optionalString stdenv.isDarwin ''
> +    # Fixes "This application failed to start because it could not find or load the Qt
> +    # platform plugin "cocoa"."
> +    wrapProgram $out/bin/cool-retro-term.app/Contents/MacOS/cool-retro-term \
> +     --set QT_QPA_PLATFORM_PLUGIN_PATH ${qtbase.bin}/lib/qt-*/plugins/platforms \
> +     --set QT_PLUGIN_PATH ${qtbase.bin}/${qtbase.qtPluginPrefix} \
> +     --set QML2_IMPORT_PATH ${qmltermwidget}/${qtbase.qtQmlPrefix}:${qtdeclarative.bin}/${qtbase.qtQmlPrefix}:${qtgraphicaleffects}/${qtbase.qtQmlPrefix}:${qtquickcontrols}/${qtbase.qtQmlPrefix}

Is this also the case if you install retro-term in your nix profile?
