From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Sat, 09 Feb 2019 21:21:50 +0000
Message-ID: <44047.rc255314098@nixpkgs.nixlore.dev>
In-Reply-To: <44047.patch.475c7c591780@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev> <44047.patch.475c7c591780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#discussion_r255314098
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.11/qtbase-additional.patch b/pkgs/development/libraries/qt-5/5.11/qtbase-additional.patch
> @@ -0,0 +1,32 @@
> [...]
> ++			// Start at the binary; this allows us to *always* start by stripping the last part.
> ++			QStringList components = applicationFilePath().split(QDir::separator());
> ++
> ++			// We don't care about /nix/store/nix-support, only /nix/store/*/nix-support
> ++			// This is why we're checking for more than 3 parts. It will bail out once /nix/xtore/*/nix-support/qt-plugin-paths has been tested.
> ++			while (components.length() > 3) {
> ++				components.removeLast();
> ++				const QString support_plugin_paths = QDir::cleanPath(QDir::separator() + components.join(QDir::separator()) + QStringLiteral("/nix-support/qt-plugin-paths"));

QtDeclarative-based applications also need `QML2_IMPORT_PATH`. Some Qt applications and all KDE applications need `XDG_DATA_DIRS` and `XDG_CONFIG_DIRS`. Could you extend this to cover those cases?
