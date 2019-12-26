From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
Date: Thu, 26 Dec 2019 15:59:41 +0000
Message-ID: <76540.patch.37636710ace9@nixpkgs.nixlore.dev>
In-Reply-To: <76540@nixpkgs.nixlore.dev>
References: <76540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76540/commits/37636710ace91ad8d130d8bb6fda3313642b5d59
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jan Tojnar <jtojnar@gmail.com>
---
 .../gnome-3/misc/gnome-flashback/default.nix  | 26 ++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
index 24bb4426cd36..9f8ed91415a8 100644
--- a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
+++ b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
@@ -30,7 +30,31 @@
 let
   pname = "gnome-flashback";
   version = "3.34.2";
-  requiredComponents = wmName: withScreenSaverProxy: "RequiredComponents=${wmName};gnome-flashback;gnome-panel;org.gnome.SettingsDaemon.A11ySettings;org.gnome.SettingsDaemon.Color;org.gnome.SettingsDaemon.Datetime;org.gnome.SettingsDaemon.Housekeeping;org.gnome.SettingsDaemon.Keyboard;org.gnome.SettingsDaemon.MediaKeys;org.gnome.SettingsDaemon.Power;org.gnome.SettingsDaemon.PrintNotifications;org.gnome.SettingsDaemon.Rfkill${stdenv.lib.optionalString withScreenSaverProxy ";org.gnome.SettingsDaemon.ScreensaverProxy"};org.gnome.SettingsDaemon.Sharing;org.gnome.SettingsDaemon.Smartcard;org.gnome.SettingsDaemon.Sound;org.gnome.SettingsDaemon.Wacom;org.gnome.SettingsDaemon.XSettings;";
+  requiredComponents = wmName: withScreenSaverProxy:
+    let
+      components = [
+        wmName
+        "gnome-flashback"
+        "gnome-panel"
+        "org.gnome.SettingsDaemon.A11ySettings"
+        "org.gnome.SettingsDaemon.Color"
+        "org.gnome.SettingsDaemon.Datetime"
+        "org.gnome.SettingsDaemon.Housekeeping"
+        "org.gnome.SettingsDaemon.Keyboard"
+        "org.gnome.SettingsDaemon.MediaKeys"
+        "org.gnome.SettingsDaemon.Power"
+        "org.gnome.SettingsDaemon.PrintNotifications"
+        "org.gnome.SettingsDaemon.Rfkill"
+      ] ++ stdenv.lib.optionals withScreenSaverProxy [
+        "org.gnome.SettingsDaemon.ScreensaverProxy"
+      ] ++ [
+        "org.gnome.SettingsDaemon.Sharing"
+        "org.gnome.SettingsDaemon.Smartcard"
+        "org.gnome.SettingsDaemon.Sound"
+        "org.gnome.SettingsDaemon.Wacom"
+        "org.gnome.SettingsDaemon.XSettings"
+      ];
+    in "RequiredComponents=${stdenv.lib.concatStringSep ";" components};";
   gnome-flashback = stdenv.mkDerivation rec {
     name = "${pname}-${version}";
 
