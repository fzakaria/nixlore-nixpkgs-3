From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Sat, 03 Feb 2018 11:58:06 +0000
Message-ID: <5071.c362800917@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-362800917
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to run @hedning's method.  But using that method, I needed to run it inside a nix-shell with `glib.dev` installed; as it failed without the gsettings command in the PATH.

So my script is:
```sh
#! /usr/bin/env nix-shell
#! nix-shell -p glib.dev -i bash
XDG_SESSION_TYPE=wayland dbus-run-session $(nix-build '<nixpkgs>' -A gnome3.gnome_session)/bin/gnome-session
```
I've played around with setting up a systemd unit to do it; but I can't fix environment errors relating to gsettings schemas:
```nix
  systemd.services.display-manager = lib.mkForce {
    description = "The worst way to run a wayland session";

    # needs gsettings in path
    # dbus-run-session expects other dbus binaries to be in PATH
    # gnome-session needs path in path
    path = with pkgs; [ glib.dev dbus bash ];
    script = let
      cfg = {
        # default from gnome3 service
        sessionPath = [ pkgs.gnome3.gnome_shell pkgs.gnome3.gnome-shell-extensions ];
      };
    in ''
      . /etc/profile

          ${lib.concatMapStrings (p: ''
            if [ -d "${p}/share/gsettings-schemas/${p.name}" ]; then
              export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${p}/share/gsettings-schemas/${p.name}
            fi

            if [ -d "${p}/lib/girepository-1.0" ]; then
              export GI_TYPELIB_PATH=$GI_TYPELIB_PATH''${GI_TYPELIB_PATH:+:}${p}/lib/girepository-1.0
              export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${p}/lib
            fi
          '') cfg.sessionPath}

      # The top of this script is copied from the gnome3 service
      # Set GTK_DATA_PREFIX so that GTK+ can find the themes
      export GTK_DATA_PREFIX=${config.system.path}

      # find theme engines
      export GTK_PATH=${config.system.path}/lib/gtk-3.0:${config.system.path}/lib/gtk-2.0

      export XDG_MENU_PREFIX=gnome-

      echo $XDG_DATA_DIRS

      # Let nautilus find extensions
      export NAUTILUS_EXTENSION_DIR=${config.system.path}/lib/nautilus/extensions-3.0/

      # Find the mouse
      export XCURSOR_PATH=~/.icons:${config.system.path}/share/icons

      # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
      ${pkgs.xdg-user-dirs}/bin/xdg-user-dirs-update

      

      # WAYLAND SPECIFIC CODE
      export XDG_SESSION_TYPE=wayland
      dbus-run-session ${pkgs.gnome3.gnome_session}/bin/gnome-session
    '';
    
    # copied from nixpkgs: https://github.com/NixOS/nixpkgs/blob/dddcd10ecce21237f8b7f8abf6acd0938bff095e/nixos/modules/services/x11/xserver.nix#L633
    after = [ "systemd-udev-settle.service" "local-fs.target" "acpid.service" "systemd-logind.service" ];
    wants = [ "systemd-udev-settle.service" ];

    # restartIfChanged = false;

    serviceConfig = {
      Restart = "always";
      RestartSec = "200ms";
      SyslogIdentifier = "display-manager";
      # Stop restarting if the display manager stops (crashes) 2 times
      # in one minute. Starting X typically takes 3-4s.
      StartLimitInterval = "30s";
      StartLimitBurst = "3";

      # TODO: put your username in here
      User = "sam";
      Group = "nogroup";
    };
  };
```
