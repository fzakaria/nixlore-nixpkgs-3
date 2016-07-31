From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xfce: dragging .desktop entries from applications menu to desktop results in "Untrusted application launcher" error
Date: Sun, 31 Jul 2016 11:57:14 +0000
Message-ID: <17399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17399
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Xfce (and other DEs) require user’s custom launchers to have `execute` bit set, e.g. with `chmod +x blah.desktop`.

It also doesn’t allow to run symlinks in `~/Desktop/` that point to real `.desktop` files in `/nix/store/`.

Dragging a launcher from Xfce applications menu and dropping it onto the desktop will result in such a symlink. Double clicking the symlink displays “Untrusted Application Launcher” error, instead of running it.

Another related problem is: the dropped symlink points to `/nix/store/$hash-$app/share/applications/$app.desktop` and therefore the link will break after upgrade. It should really point to `/run/current-system/sw/share/applications/$app.desktop`.
### Steps to reproduce
1. Install Xfce.
2. Open applications menu.
3. Drag any application from there and drop it on the desktop.
4. Try to run (double-click) the dropped icon.
## Technical details
- System: 16.03.1162.1425a1f (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.1162.1425a1f"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17399
