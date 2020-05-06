From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] Apply suggestions from code review
Date: Wed, 06 May 2020 04:52:44 +0000
Message-ID: <87054.patch.7e77a54d14f3@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/7e77a54d14f3aeaf817de52c97c62510ab61dfd8
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/themix/gui/unwrapped.nix       | 11 ++++-------
 .../misc/themix/import-images/default.nix             | 11 +----------
 pkgs/applications/misc/themix/theme-oomox/default.nix |  6 +++---
 pkgs/top-level/all-packages.nix                       |  4 ++--
 4 files changed, 10 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/misc/themix/gui/unwrapped.nix b/pkgs/applications/misc/themix/gui/unwrapped.nix
index cfc8e82efd11..a01028a97e05 100644
--- a/pkgs/applications/misc/themix/gui/unwrapped.nix
+++ b/pkgs/applications/misc/themix/gui/unwrapped.nix
@@ -29,11 +29,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ wrapGAppsHook ];
 
-  buildInputs = [ python3 ] ++ (with python3.pkgs; [
-    pygobject3
-  ]) ++ [
-    gettext gtk3 gobject-introspection hicolor-icon-theme
-  ];
+  buildInputs = [ python3 gettext gtk3 gobject-introspection hicolor-icon-theme ]
+    ++ (with python3.pkgs; [ pygobject3 ]);
 
   buildPhase = ''
     runHook preBuild
@@ -57,9 +54,9 @@ stdenv.mkDerivation rec {
     gappsWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Plugin-based theme designer GUI for desktop/console environments";
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/themix-project/oomox";
     license = licenses.gpl3;
     maintainers = with maintainers; [ mnacamura ];
     platforms = platforms.linux;
diff --git a/pkgs/applications/misc/themix/import-images/default.nix b/pkgs/applications/misc/themix/import-images/default.nix
index b2f718c75936..3073ff0b4844 100644
--- a/pkgs/applications/misc/themix/import-images/default.nix
+++ b/pkgs/applications/misc/themix/import-images/default.nix
@@ -5,10 +5,6 @@
 # , enableHaishoku ? false
 }:
 
-let
-  inherit (stdenv.lib) optionals;
-in
-
 stdenv.mkDerivation rec {
   pname = "themix-import-images";
 
@@ -29,12 +25,7 @@ stdenv.mkDerivation rec {
 
   installTargets = "install_import_images";
 
-  meta = {
+  meta = themix-gui.meta // {
     description = "Plugin for Themix GUI designer to get color palettes from images";
-    inherit (themix-gui.meta)
-    homepage
-    license
-    maintainers
-    platforms;
   };
 }
diff --git a/pkgs/applications/misc/themix/theme-oomox/default.nix b/pkgs/applications/misc/themix/theme-oomox/default.nix
index 4b02b0a11137..f726e5e12cd3 100644
--- a/pkgs/applications/misc/themix/theme-oomox/default.nix
+++ b/pkgs/applications/misc/themix/theme-oomox/default.nix
@@ -48,12 +48,12 @@ stdenv.mkDerivation rec {
   installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
 
   postInstall = ''
-    cp -r __pycache__ "$out/opt/oomox/plugins/theme_oomox"/
+    cp -r __pycache__ $out/opt/oomox/plugins/theme_oomox/
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Oomox theme plugin for Themix GUI designer";
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/themix-project/oomox";
     license = licenses.gpl3;
     maintainers = with maintainers; [ mnacamura ];
     platforms = platforms.linux;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04af49b9247f..a665e4fab0a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30578,8 +30578,8 @@ in
   terranix = callPackage ../applications/networking/cluster/terranix {};
 
   inherit (callPackage ../applications/misc/themix {})
-  themix-gui
-  themixPlugins;
+    themix-gui
+    themixPlugins;
 
   tilt = callPackage ../applications/networking/cluster/tilt {};
 
