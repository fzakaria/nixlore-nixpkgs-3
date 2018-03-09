From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: make it possible / document how to override steamrt dependencies
Date: Fri, 09 Mar 2018 01:11:52 +0000
Message-ID: <32881.c371679919@nixpkgs.nixlore.dev>
In-Reply-To: <32881@nixpkgs.nixlore.dev>
References: <32881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32881#issuecomment-371679919
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, for anyone else encountering this problem:
screeps requires a handful of libraries the steam runtime already ships, but it requires a newer version of it. So my solution is to set the launch options for it in steam to 
```
LD_LIBRARY_PATH=/lib:$LD_LIBRARY_PATH %command%
```

And to put the following in my configuration.nix:
```
nixpkgs.config.packageOverrides = pkgs: {
    steam = pkgs.steam.override {
      extraPkgs = pkgs: with pkgs; [
        gnome3.gtk
        zlib
        dbus
        freetype
        glib
        atk
        cairo
        gdk_pixbuf
        pango
        fontconfig
        xorg.libxcb
      ];
    };
  };
```

This adds libraries that are not automatically given through the steam package and overrides some of the libraries used by the steam runtime.

This is a dirty hack. Is there a reason the steam runtime uses such old versions of libraries?
