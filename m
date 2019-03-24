From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome3: make mimeapps desktop specific
Date: Sun, 24 Mar 2019 10:50:52 +0000
Message-ID: <58203.patch.34dade6e2db9@nixpkgs.nixlore.dev>
In-Reply-To: <58203@nixpkgs.nixlore.dev>
References: <58203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58203/commits/34dade6e2db998c8e235910d803687b17b13265e
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They will only be applied when $XDG_CURRENT_DESKTOP == gnome [0]

I've already done this for Pantheon in NixOS.

[0]: https://specifications.freedesktop.org/mime-apps-spec/latest/ar01s02.html
---
 nixos/modules/services/x11/desktop-managers/gnome3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index ea01749349de..fec54546a571 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -8,7 +8,7 @@ let
   # Prioritize nautilus by default when opening directories
   mimeAppsList = pkgs.writeTextFile {
     name = "gnome-mimeapps";
-    destination = "/share/applications/mimeapps.list";
+    destination = "/share/applications/gnome-mimeapps.list";
     text = ''
       [Default Applications]
       inode/directory=nautilus.desktop;org.gnome.Nautilus.desktop
