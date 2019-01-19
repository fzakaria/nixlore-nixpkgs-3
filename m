From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Sat, 19 Jan 2019 01:41:35 +0000
Message-ID: <53695.c455737731@nixpkgs.nixlore.dev>
In-Reply-To: <53695@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#issuecomment-455737731
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running

```nix
{ pkgs, config, ... }: {
  services.xserver = {
    displayManager.gdm = {
      enable = true;
      debug = true;
    };
    desktopManager.gnome3 = {
      enable = true;
      debug = true;
      flashback.enableMetacity = true;
    };
  };
}
```

in a VM and found two issues:

1. The Applications menu is empty. We probably need either

    ```
    environment.systemPackages = [ pkgs.gnome3.gnome-menus ];
    environment.pathsToLink = [ "/share/desktop-directories" ];
    ```

    or better yet

    ```
      preFixup = ''
        gappsWrapperArgs+=(
          --prefix XDG_DATA_DIRS : "${gnome-menus}/share"
        )
      '';
    ```

    in `gnome-panel`

2. I cannot lock the screen:

    ```
    Jan 19 01:00:48 nixos .gnome-panel-wr[1180]: Could not ask screensaver to lock: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.ScreenSaver was not provided by any .service files
    ```

    Packaging [`gnome-screensaver`](https://gitlab.gnome.org/Archive/gnome-screensaver) and adding it to `dbus.packages` will be needed to support this.
