From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.dash-to-dock: init at version v57
Date: Mon, 24 Apr 2017 12:50:30 +0000
Message-ID: <25170.rc112936499@nixpkgs.nixlore.dev>
In-Reply-To: <25170.rc112915503@nixpkgs.nixlore.dev>
References: <25170@nixpkgs.nixlore.dev> <25170.rc112915503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25170#discussion_r112936499
X-GitHub-Login: emanueleperuffo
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

Oh.. I didn't know, thanks.
I'll fix it asap.
