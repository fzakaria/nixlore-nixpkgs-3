From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Thu, 06 Jun 2019 17:32:48 +0000
Message-ID: <61348.rc291292961@nixpkgs.nixlore.dev>
In-Reply-To: <61348.rc291206651@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev> <61348.rc291206651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#discussion_r291292961
X-GitHub-Login: abbradar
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

Ah yes, was commenting from phone.
