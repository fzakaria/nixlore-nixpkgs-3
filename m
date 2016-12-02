From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?No_sane_way_to_change_user=E2=80=99s_profile_picture_in_GNOME?=
Date: Fri, 02 Dec 2016 22:52:40 +0000
Message-ID: <20872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20872
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In GNOME, each regular user can have a picture associated with their account. This picture will be shown e.g. in the GDM menu.

Currently, the only way to change the picture is to edit `/var/lib/AccountsService/users/${user.name}` and add a line similar to:

```
Icon=/run/current-system/sw/share/pixmaps/faces/soccerball.png
```

### Steps to reproduce

Install GNOME → open System Settings → Users → click on the default user picture → try to change it to something else. Nothing happens.

Corresponding `journalctl` entry:

```
Dec 02 23:35:19 nixos org.gnome.Shell.desktop[2689]: (gnome-control-center:3078):
   AccountsService-WARNING **: SetIconFile call failed:
   GDBus.Error:org.freedesktop.Accounts.Error.PermissionDenied:
   Authentication is required
```

## Technical details

* System: 16.09.1135.b833b10 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1135.b833b10"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20872
