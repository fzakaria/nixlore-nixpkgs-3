From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.dash-to-dock: init at version v57
Date: Mon, 24 Apr 2017 10:46:01 +0000
Message-ID: <25170.rc112915503@nixpkgs.nixlore.dev>
In-Reply-To: <25170.patch.c1bc3012bb66@nixpkgs.nixlore.dev>
References: <25170@nixpkgs.nixlore.dev> <25170.patch.c1bc3012bb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25170#discussion_r112915503
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/dash-to-dock/fix-paths.patch b/pkgs/desktops/gnome-3/extensions/dash-to-dock/fix-paths.patch
> @@ -0,0 +1,17 @@
> [...]
> + TOLOCALIZE =  prefs.js
> + MSGSRC = $(wildcard po/*.po)
> +-ifeq ($(strip $(DESTDIR)),)
> +-	INSTALLBASE = $(HOME)/.local/share/gnome-shell/extensions
> +-else
> +-	INSTALLBASE = $(DESTDIR)/usr/share/gnome-shell/extensions
> +-endif
> ++INSTALLBASE = $(out)/share/gnome-shell/extensions

you can achieve the same by changing `makeFlags` in default.nix:

```
makeFlags = [ "INSTALLBASE=$(out)/share/gnome-shell/extensions" ];
```
