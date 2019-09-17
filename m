From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Introduce environment.profileRelativeSessionVariables
Date: Tue, 17 Sep 2019 12:21:18 +0000
Message-ID: <68492.rc325134670@nixpkgs.nixlore.dev>
In-Reply-To: <68492.patch.feab607ae534@nixpkgs.nixlore.dev>
References: <68492@nixpkgs.nixlore.dev> <68492.patch.feab607ae534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68492#discussion_r325134670
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -219,8 +219,6 @@ in
>          # Load themes from system environment
>          QT_PLUGIN_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtPluginPrefix;
>          QML2_IMPORT_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtQmlPrefix;

These two seem like they should also be handled. `QT_PLUGIN_PATH` is set, but to something different. `QML2_IMPORT_PATH` isn't set. Not sure if this is suspicious or not.
