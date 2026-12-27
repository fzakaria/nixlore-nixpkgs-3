From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amberol: background playback fails
Date: Sun, 27 Dec 2026 04:01:21 +0000
Message-ID: <607132.c8111388395@nixpkgs.nixlore.dev>
In-Reply-To: <607132@nixpkgs.nixlore.dev>
References: <607132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607132#issuecomment-8111388395
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227040121.o0QRpNiQ3xffOjYsZQbUtbrqO2FR9h3TUYJpKfD9wkM@z>

First, I should probably note that my previous workaround worked only for the CLI use case.

> Background play with the Flatpak version (on the top) works perfectly fine but doesn't work with the one we ship (it uses the cgroup from the terminal since it was launched there).

Thank you for this. It helped me pieced everything together.

For some silly reasons, `xdg-desktop-portal` requires the `app-` prefix for `cgroup` to populate `AppId` and, thus, allow the background request (https://github.com/ghostty-org/ghostty/pull/7959). It looks like with Flatpak, Amberol would be assigned the said prefix automatically, and such would often be the case as well for apps started through the GNOME launcher (they would be prefixed with `app-gnome-` from my testing).

But in our case, `DBusActivatable` was set to `true` in `io.bassi.Amberol.desktop`. This seems to cause GNOME to delegate the launch to D-Bus, which prevents the addition of `app-gnome-` in favour of a `dbus-` one. One my end, this was enough to solve this particular issue:
```nix
postBuild = ''
  desktop-file-edit --set-key=DBusActivatable --set-value=false \
    "$out/share/applications/io.bassi.Amberol.desktop"
'';
```
But we have more than one issues at hand. Overriding the desktop file would allow GNOME to append the prefix, which allows for background playback only if it is started through the launcher. Starting Amberol through the CLI still causes `xdg-desktop-portal` to reject the background request and thus resets the `dconf` setting unexpectedly. This is perhaps due to the lack of `app-gnome-` prefix, which I was able to workaround previously with some hint from KDE's snippet:
```nix
paths = [
  (pkgs.writeShellScriptBin "amberol" ''
    exec systemd-run --user --scope --slice=app.slice \
      --unit="app-io.bassi.Amberol-$$.scope" \
      -- "${pkgs.lib.getExe pkgs.amberol}" "$@"
  '')
  pkgs.amberol
];
```
If it is only an issue with the CLI, one could possibly consider it negligible and implement only the elegant solution with `desktop-file-edit`. But it gets more complicated. The Home Manager module adds a [`systemd` service](https://github.com/nix-community/home-manager/blob/b6cc56a63aff4bbf35f9b147820d3ff55a4acdce/modules/services/amberol.nix#L62-L77) that starts Amberol in advance. A subsequent launch appears to bind the process to the service, which was not started through the GNOME launcher and, thus, lack the appropriate prefix. This again causes a reset of `dconf` settings and fails the background request. If we do only implement the elegant solution, we, at minimum, have to modify the service or remove it (for I do not understand why it is necessary).

The `desktop-file` workaround looks pretty okay to me. But I still wonder if there is a better way to get it to work for the CLI use case and to accommodate the Home Manager service. Do note that this is all my conjecture. My knowledge of the whole `cgroup` mess is superficial.

> It still worked few days ago. So NixOS did something to break it somehow recently.

I wonder if there is a way for us to find out what has changed now that we kind of grasp the issues at hand.
