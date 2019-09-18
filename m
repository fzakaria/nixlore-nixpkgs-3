From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Introduce environment.profileRelativeSessionVariables
Date: Wed, 18 Sep 2019 10:43:52 +0000
Message-ID: <68492.rc325604714@nixpkgs.nixlore.dev>
In-Reply-To: <68492.rc325134670@nixpkgs.nixlore.dev>
References: <68492@nixpkgs.nixlore.dev> <68492.rc325134670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68492#discussion_r325604714
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -219,8 +219,6 @@ in
>          # Load themes from system environment
>          QT_PLUGIN_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtPluginPrefix;
>          QML2_IMPORT_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtQmlPrefix;

`QT_PLUGIN_PATH` and `QML2_IMPORT_PATH` should not be set system-wide because the paths have version-specific prefixes. For historical reasons, they actually are set system-wide at the moment, but it is important that SDDM keep these locally-hardcoded paths.
