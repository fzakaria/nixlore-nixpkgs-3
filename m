From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm: add module option to set users profile picture
Date: Sat, 05 Oct 2019 21:21:27 +0000
Message-ID: <70492.patch.67dde26a38a7@nixpkgs.nixlore.dev>
In-Reply-To: <70492@nixpkgs.nixlore.dev>
References: <70492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70492/commits/67dde26a38a7c3d5cfbb4f6509dc43f31ea84d54
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/sddm.nix    | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index 8847acb0c604..41202cf7776d 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -28,6 +28,14 @@ let
     ${cfg.stopScript}
   '';
 
+  facesEnv = pkgs.linkFarm "sddm-faces" (mapAttrsToList (user: face: {
+    name = "${user}.face.icon";
+    path = face;
+  }) ({
+    root = "${sddm}/share/sddm/faces/root.face.icon";
+    "" = "${sddm}/share/sddm/faces/.face.icon";
+  } // cfg.faces));
+
   cfgFile = pkgs.writeText "sddm.conf" ''
     [General]
     HaltCommand=${pkgs.systemd}/bin/systemctl poweroff
@@ -39,7 +47,7 @@ let
     [Theme]
     Current=${cfg.theme}
     ThemeDir=/run/current-system/sw/share/sddm/themes
-    FacesDir=/run/current-system/sw/share/sddm/faces
+    FacesDir=${facesEnv}
 
     [Users]
     MaximumUid=${toString config.ids.uids.nixbld}
@@ -122,6 +130,15 @@ in
         '';
       };
 
+      faces = mkOption {
+        default = {};
+        example = { alice = "/path/to/picture"; };
+        description = ''
+          the picture to set as a user's profile photo in SDDM
+        '';
+        type = types.attrsOf types.path;
+      };
+
       autoNumlock = mkOption {
         type = types.bool;
         default = false;
