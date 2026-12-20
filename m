From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pantheon.elementary-bluetooth-daemon: 1.1.0 -> 8.0.0
Date: Sun, 20 Dec 2026 06:29:28 +0000
Message-ID: <604953.patch.167d0f41007a@nixpkgs.nixlore.dev>
In-Reply-To: <604953@nixpkgs.nixlore.dev>
References: <604953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604953/commits/167d0f41007a069c75deb4194c7805f75211eacc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/bluetooth-daemon/compare/1.1.0...8.0.0
---
 .../services/desktop-managers/pantheon.nix    | 26 ++++++++++---------
 .../elementary-bluetooth-daemon/default.nix   | 18 +++++++------
 2 files changed, 24 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index 24fa8fb8a1ff..0ea5c6ecf32f 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -198,6 +198,7 @@ in
         pantheon.elementary-session-settings
         pantheon.elementary-settings-daemon
         pantheon.pantheon-agent-polkit
+        pantheon.elementary-bluetooth-daemon
       ];
       programs.dconf.enable = true;
       networking.networkmanager.enable = mkDefault true;
@@ -209,18 +210,19 @@ in
         "org.gnome.SettingsDaemon.XSettings.service"
       ];
 
-      systemd.user.services."io.elementary.settings-daemon" = {
-        # https://github.com/NixOS/nixpkgs/issues/81138
-        wantedBy = [ "gnome-session-initialized.target" ];
-        # The daemon might launch external applications via g_app_info_launch.
-        environment.PATH = lib.mkForce null;
-      };
-
-      systemd.user.services."io.elementary.desktop.agent-polkit" = {
-        # Same as above.
-        wantedBy = [ "gnome-session-initialized.target" ];
-        environment.PATH = lib.mkForce null;
-      };
+      systemd.user.services =
+        lib.genAttrs
+          [
+            "io.elementary.settings-daemon"
+            "io.elementary.desktop.agent-polkit"
+            "io.elementary.bluetooth"
+          ]
+          (_: {
+            # https://github.com/NixOS/nixpkgs/issues/81138
+            wantedBy = [ "gnome-session-initialized.target" ];
+            # These services might launch external applications via g_app_info_launch.
+            environment.PATH = lib.mkForce null;
+          });
 
       # Global environment
       environment.systemPackages =
diff --git a/pkgs/desktops/pantheon/services/elementary-bluetooth-daemon/default.nix b/pkgs/desktops/pantheon/services/elementary-bluetooth-daemon/default.nix
index 853f03b8633d..548981bf4162 100644
--- a/pkgs/desktops/pantheon/services/elementary-bluetooth-daemon/default.nix
+++ b/pkgs/desktops/pantheon/services/elementary-bluetooth-daemon/default.nix
@@ -6,21 +6,22 @@
   ninja,
   pkg-config,
   vala,
-  wrapGAppsHook3,
-  granite,
-  gtk3,
+  wrapGAppsHook4,
+  granite7,
+  gtk4,
+  systemdLibs,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "elementary-bluetooth-daemon";
-  version = "1.1.0";
+  version = "8.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "bluetooth-daemon";
     rev = finalAttrs.version;
-    hash = "sha256-Qr4hg2OY7l/LpGB+/yfIXCnjCXsjQLFZX9f4CoYRtLo=";
+    hash = "sha256-pTUBn6rBn0wdvdPckGjCf5QtTWUNcr9qAGxf7ofgMa4=";
   };
 
   nativeBuildInputs = [
@@ -28,12 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     vala
-    wrapGAppsHook3
+    wrapGAppsHook4
   ];
 
   buildInputs = [
-    granite
-    gtk3
+    granite7
+    gtk4
+    systemdLibs
   ];
 
   passthru = {
