From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus activation still fails for user installed packages
Date: Sun, 20 Aug 2023 16:52:42 +0000
Message-ID: <27481.c1685328979@nixpkgs.nixlore.dev>
In-Reply-To: <27481@nixpkgs.nixlore.dev>
References: <27481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27481#issuecomment-1685328979
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked at this a bit further and found that `systemctl --user show-environment`, which shows the environment variables the user manager will set for processes it spawns has an `XDG_DATA_DIR` that *does* include `<user-home-dir-root>/.nix-profile/share`. So the question seems to be why the dbus daemon doesn't pick that up.

This doesn't seem like the "correct" way to solve the problem, but I got things working with the following in my `home.nix`:
```
  # Attempt to work around dbus user service not including ~/.nix-profile/share
  # in XDG_DATA_DIRS
  xdg.configFile.dbus-xdg-data-dir-env-override = {
    target="systemd/user/dbus.service.d/override.conf";
    text = ''
      [Service]
      Environment="XDG_DATA_DIRS=/home/${config.home.username}/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/home/${config.home.username}/.nix-profile/share:/etc/profiles/per-user/${config.home.username}/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share"
    '';
  };
```
