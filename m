From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] pantheon.switchboard: 8.0.3 -> 9.0.0
Date: Mon, 21 Dec 2026 21:34:44 +0000
Message-ID: <605724.patch.e3be714b4178@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/e3be714b417892a78b40d7bff41dbb2a1cb07dfc
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/switchboard/compare/8.0.3...9.0.0
---
 .../pantheon/apps/switchboard/default.nix     |  4 ++--
 .../apps/switchboard/plugs-path-env.patch     | 20 +++++++++----------
 2 files changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard/default.nix b/pkgs/desktops/pantheon/apps/switchboard/default.nix
index 3d0345dae4f4..b16150737885 100644
--- a/pkgs/desktops/pantheon/apps/switchboard/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "switchboard";
-  version = "8.0.3";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "switchboard";
     rev = version;
-    hash = "sha256-pVXcY/QSjgBcTr0sFQnPxICoQ0tpy2fEJ687zHEDXA0=";
+    hash = "sha256-YTvXVft/3W68rQL78jEXSpBtcTEDMP9M8wz7EA3ZGwo=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/desktops/pantheon/apps/switchboard/plugs-path-env.patch b/pkgs/desktops/pantheon/apps/switchboard/plugs-path-env.patch
index d5931d59ec9a..55bbab03b4b7 100644
--- a/pkgs/desktops/pantheon/apps/switchboard/plugs-path-env.patch
+++ b/pkgs/desktops/pantheon/apps/switchboard/plugs-path-env.patch
@@ -1,21 +1,19 @@
 diff --git a/lib/PlugsManager.vala b/lib/PlugsManager.vala
-index 8b21e7b..bc36321 100644
+index d19be70..8142a99 100644
 --- a/lib/PlugsManager.vala
 +++ b/lib/PlugsManager.vala
-@@ -36,7 +36,15 @@ public class Switchboard.PlugsManager : GLib.Object {
+@@ -50,6 +50,14 @@ public class Switchboard.PlugsManager : GLib.Object {
+             }
+         }
  
-     private PlugsManager () {
-         plugs = new Gee.LinkedList<Switchboard.Plug> ();
--        var base_folder = File.new_for_path (Build.PLUGS_DIR);
-+
-+        var plugs_path = Environment.get_variable("SWITCHBOARD_PLUGS_PATH");
++        var plugs_path = Environment.get_variable ("SWITCHBOARD_PLUGS_PATH");
 +        if (plugs_path != null) {
 +            debug ("SWITCHBOARD_PLUGS_PATH set to %s", plugs_path);
++            plugin_paths = { plugs_path };
 +        } else {
 +            critical ("SWITCHBOARD_PLUGS_PATH not set");
 +        }
 +
-+        var base_folder = File.new_for_path (plugs_path);
-         find_plugins (base_folder);
-     }
- 
+         foreach (unowned string path in plugin_paths) {
+             find_plugins (File.new_for_path (path));
+         }
