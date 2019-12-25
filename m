From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mate DE cannot list themes
Date: Wed, 25 Dec 2019 18:39:24 +0000
Message-ID: <75445.c568921502@nixpkgs.nixlore.dev>
In-Reply-To: <75445@nixpkgs.nixlore.dev>
References: <75445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75445#issuecomment-568921502
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [`gtk_rc_get_theme_dir`](https://gitlab.gnome.org/GNOME/gtk/blob/gtk-3-24/gtk/deprecated/gtkrc.c#L805) uses the environment variable `GTK_DATA_PREFIX`, if it is defined.
> 
> Does it used to be defined in some NixOS module, and has that changed?

We patch gtk2 like https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gtk/patches/gtk2-theme-paths.patch so that function works there without having to set `GTK_DATA_PREFIX` which isn't good. By all means mate shouldn't use this totally deprecated function at all, especially in gtk3.
