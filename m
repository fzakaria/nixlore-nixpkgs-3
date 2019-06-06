From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Thu, 06 Jun 2019 14:49:12 +0000
Message-ID: <61348.rc291221344@nixpkgs.nixlore.dev>
In-Reply-To: <61348.rc291206651@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev> <61348.rc291206651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#discussion_r291221344
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -34,6 +50,29 @@ stdenv.mkDerivation rec {
>    preConfigure = ''
>      substituteInPlace src/plugins/plugins.pro \
>        --replace '$$[QT_INSTALL_QML]/QtQuick/Controls' '${qtquickcontrols}/${qtbase.qtQmlPrefix}/QtQuick/Controls'
> +
> +    # Fix paths for llvm/clang includes directories.

Ok, but you commented in wrong place, fix for include directories still needed. Patches to correct clazy plugin name is now fetched from upstream.
