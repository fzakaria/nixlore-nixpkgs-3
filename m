From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: murrine engine not found when using XFCE
Date: Sat, 18 Jun 2016 21:09:31 +0000
Message-ID: <16268.c226964988@nixpkgs.nixlore.dev>
In-Reply-To: <16268@nixpkgs.nixlore.dev>
References: <16268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16268#issuecomment-226964988
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled both gtk2 and gtk3 themes (and enabled icon theme for them) next way:

``` shell
    extraInit = ''
      # GTK2 theme
      export GTK_PATH=$GTK_PATH:${pkgs.gtk-engine-murrine}/lib/gtk-2.0:${pkgs.pkgsi686Linux.gtk-engine-murrine}/lib/gtk-2.0
      export GTK2_RC_FILES=${pkgs.writeText "iconrc" ''gtk-icon-theme-name="Numix-Light"''}:${pkgs.numix_solarized-gtk-theme}/share/themes/Numix\ Solarized/gtk-2.0/gtkrc:$GTK2_RC_FILES
      # GTK3 theme
      export GTK_THEME="Numix Solarized"
      # export XDG_DATA_DIRS="${pkgs.numix_solarized-gtk-theme}/share:$XDG_DATA_DIRS"
      # export XDG_CONFIG_DIRS="/etc/xdg:$XDG_CONFIG_DIRS"

      # SVG loader for pixbuf (needed for svg icon themes)
      export GDK_PIXBUF_MODULE_FILE=$(echo ${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/*/loaders.cache)
      # Set GTK_DATA_PREFIX so that GTK+ can find the system themes.
      export GTK_DATA_PREFIX=$GTK_DATA_PREFIX:${config.system.path}:${pkgs.numix_solarized-gtk-theme}
    '';
```

It works for me.
