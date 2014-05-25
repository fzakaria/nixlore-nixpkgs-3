From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/GNOME3: Network and Trash does not work in Files (nautilus)
Date: Sun, 25 May 2014 17:21:56 +0000
Message-ID: <2746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2746
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this happens when trying to access the Trash in the Files application (nautilus):

```
Sorry, could not display all the contents of “trash:///”: Operation not supported.
```

A similar message pops up if trying to access Network.

Looking at this Arch Linux forum post, https://bbs.archlinux.org/viewtopic.php?id=148694, I thought this should fix it:

```
diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 8c17b27..920b53e 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -87,7 +87,7 @@ in {
           # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
           ${pkgs.xdg-user-dirs}/bin/xdg-user-dirs-update

-          ${gnome3.gnome_session}/bin/gnome-session&
+          ${pkgs.dbus_daemon}/bin/dbus-launch --exit-with-session ${gnome3.gnome_session}/bin/gnome-session&
           waitPID=$!
         '';
       };
```

But it didn't change anything :-/

(I'm on the release-14.04 branch, I haven't tested master.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2746
