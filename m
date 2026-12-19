From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri-qt6.morph-browser: 1.99.6 -> 1.99.7
Date: Sat, 19 Dec 2026 02:26:02 +0000
Message-ID: <604485.patch.8bb79d838011@nixpkgs.nixlore.dev>
In-Reply-To: <604485@nixpkgs.nixlore.dev>
References: <604485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604485/commits/8bb79d83801190de82704411e13c5babfee1064a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/morph-browser/default.nix    | 20 ++-----------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/desktops/lomiri/applications/morph-browser/default.nix b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
index 803db9f52c00..588d2b26ea97 100644
--- a/pkgs/desktops/lomiri/applications/morph-browser/default.nix
+++ b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
@@ -35,13 +35,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "morph-browser";
-  version = "1.99.6";
+  version = "1.99.7";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/morph-browser";
     tag = finalAttrs.version;
-    hash = "sha256-VvkIVODMV9iQiYlMxgUS/Q3xhQ5TMwU5GkuiI09xG+Y=";
+    hash = "sha256-YgUuxeqi7UQ9Ho9KPCQiUhKIhKu0iqUVVPob8NJSySo=";
   };
 
   outputs = [
@@ -62,22 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace doc/CMakeLists.txt \
       --replace-fail 'COMMAND ''${QDOC_BIN} -qt5' 'COMMAND ''${QDOC_BIN}'
   ''
-  # Needed for compat with qqc2-suru-style >=0.20261113
-  # https://gitlab.com/ubports/development/core/morph-browser/-/merge_requests/675
-  + ''
-    substituteInPlace \
-      src/app/qml-qt6/ContentExportDialog.qml \
-      src/app/browserapplication.cpp \
-      --replace-fail \
-        'QtQuick.Controls.Suru' \
-        'Suru'
-
-    substituteInPlace \
-      src/app/qml-qt6/ContentExportDialog.qml \
-      --replace-fail \
-        'Suru 2.2' \
-        'Suru 1.0'
-  ''
   + lib.optionalString (!withDocumentation) ''
     substituteInPlace CMakeLists.txt \
       --replace-fail 'add_subdirectory(doc)' 'message(WARNING "[Nix] Not building documentation")'
