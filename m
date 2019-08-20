From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: init
Date: Tue, 20 Aug 2019 03:20:33 +0000
Message-ID: <66392.rc315492488@nixpkgs.nixlore.dev>
In-Reply-To: <66392.rc315489865@nixpkgs.nixlore.dev>
References: <66392@nixpkgs.nixlore.dev> <66392.rc315489865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66392#discussion_r315492488
X-GitHub-Login: worldofpeace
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

> (What exactly are qxdgdesktopportal and qflatpak here? From a cursory look looks like it's an implementation detail for portals...)

I'm guess that perhaps those get set environmentally within the flatpak sandbox, so nixos configuration wouldn't be needed there

> What about other options, like qt5ct?

It doesn't sound declarative 
```
Whether to enable the Qt5 Configuration Tool (qt5ct), a
program that allows users to configure Qt5 settings (theme,
font, icons, etc.) under desktop environments or window
manager without Qt integration.
```

And for the lxqt plugin, I've happened to find out today that their session script sets them manually.
