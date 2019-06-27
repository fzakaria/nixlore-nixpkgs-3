From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gtk3: wrap demos, cleanup output
Date: Thu, 27 Jun 2019 20:44:25 +0000
Message-ID: <63874.patch.91374d71eeb6@nixpkgs.nixlore.dev>
In-Reply-To: <63874@nixpkgs.nixlore.dev>
References: <63874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63874/commits/91374d71eeb6023a85482aed8eab33881c9270c0
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk+/3.x.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/libraries/gtk+/3.x.nix b/pkgs/development/libraries/gtk+/3.x.nix
index 7db4037e476c..60c04bf8a59d 100644
--- a/pkgs/development/libraries/gtk+/3.x.nix
+++ b/pkgs/development/libraries/gtk+/3.x.nix
@@ -152,6 +152,20 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  # Make all demo related things in dev
+  postFixup =  ''
+    moveToOutput share/icons/hicolor "$dev"
+    moveToOutput share/applications "$dev"
+    moveToOutput share/gsettings-schemas "$dev"
+
+    demos=(gtk3-demo gtk3-demo-application gtk3-icon-browser gtk3-widget-factory)
+
+    for program in ''${demos[@]}; do
+      wrapProgram $dev/bin/$program \
+        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$dev/share/gsettings-schemas/${pname}-${version}"
+    done
+  '';
+
   passthru = {
     updateScript = gnome3.updateScript {
       packageName = "gtk+";
