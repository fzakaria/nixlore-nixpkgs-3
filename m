From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Tue, 20 Aug 2019 03:04:14 +0000
Message-ID: <66392.rc315489865@nixpkgs.nixlore.dev>
In-Reply-To: <66392.patch.1d0d69a214a8@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.patch.1d0d69a214a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315489865
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +      enable = mkEnableOption "Qt5 themeing configuration";
> +
> +      platformTheme = mkOption {
> +        type = types.enum [
> +          "gtk2"
> +          "gnome"
> +        ];

What about other options, like qt5ct?

```
.../nixpkgs/nixpkgs $ nix-locate -r plugins/platformthemes.*.so | cut -d/ -f9 | sort -u
KDEPlasmaPlatformTheme.so
liblthemeengine.so
libqdeepin.so
libqgnomeplatform.so
libqgtk2.so
libqgtk3.so
libqt5ct.so
libqtlxqt.so
libqflatpak.so
libqxdgdesktopportal.so
```

(What exactly are [qxdgdesktopportal](https://github.com/qt/qtbase/tree/5.12/src/plugins/platformthemes/xdgdesktopportal) and qflatpak here? From a cursory look looks like it's an implementation detail for portals...)
