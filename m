From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] chrome: fix icons.
Date: Fri, 11 Aug 2017 13:33:42 +0000
Message-ID: <28153.patch.517e23ad39cf@nixpkgs.nixlore.dev>
In-Reply-To: <28153@nixpkgs.nixlore.dev>
References: <28153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28153/commits/517e23ad39cf2533811a9879b949723ded7f0d6f
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/default.nix | 7 ++-----
 .../networking/browsers/google-chrome/default.nix          | 7 +++----
 2 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index ca09f17d28cf..d08bc561e727 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -68,7 +68,6 @@ let
   inherit (stdenv.lib) versionAtLeast;
 
   gtk = if (versionAtLeast version "59.0.0.0") then gtk3 else gtk2;
-  gnome = if (versionAtLeast version "59.0.0.0") then gnome3 else gnome2;
 
 in stdenv.mkDerivation {
   name = "chromium${suffix}-${version}";
@@ -79,11 +78,9 @@ in stdenv.mkDerivation {
 
     # needed for GSETTINGS_SCHEMAS_PATH
     gsettings_desktop_schemas glib gtk
-
+  ] ++ stdenv.lib.optional (versionAtLeast version "59.0.0.0") gnome3.dconf
     # needed for XDG_ICON_DIRS
-    gnome.defaultIconTheme
-  ] ++ stdenv.lib.optional (versionAtLeast version "59.0.0.0") gnome3.dconf;
-
+    ++ stdenv.lib.optional (versionAtLeast version "59.0.0.0") gnome3.defaultIconTheme;
   outputs = ["out" "sandbox"];
 
   buildCommand = let
diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
index 44d7dbfa7151..333a17ae9691 100644
--- a/pkgs/applications/networking/browsers/google-chrome/default.nix
+++ b/pkgs/applications/networking/browsers/google-chrome/default.nix
@@ -46,7 +46,6 @@ let
   };
 
   gtk = if (versionAtLeast version "59.0.0.0") then gtk3 else gtk2;
-  gnome = if (versionAtLeast version "59.0.0.0") then gnome3 else gnome2;
 
   deps = [
     stdenv.cc.cc
@@ -76,10 +75,10 @@ in stdenv.mkDerivation rec {
 
     # needed for GSETTINGS_SCHEMAS_PATH
     gsettings_desktop_schemas glib gtk
-
+  ] ++ stdenv.lib.optional (versionAtLeast version "59.0.0.0") gnome3.dconf
     # needed for XDG_ICON_DIRS
-    gnome.defaultIconTheme
-  ] ++ stdenv.lib.optional (versionAtLeast version "59.0.0.0") gnome3.dconf;
+    ++ stdenv.lib.optional (versionAtLeast version "59.0.0.0") gnome3.defaultIconTheme;
+
 
   unpackPhase = ''
     ar x $src
