From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5/webengine: refactor qmake flags
Date: Sun, 08 Apr 2018 07:28:30 +0000
Message-ID: <38606.patch.957c18854907@nixpkgs.nixlore.dev>
In-Reply-To: <38606@nixpkgs.nixlore.dev>
References: <38606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38606/commits/957c18854907514cc22328a0d0471c51d09fdab1
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WEBENGINE_CONFIG was removed, instead command line qmake flags must be
used (see #36729).
---
 .../libraries/qt-5/modules/qtwebengine.nix            | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 4be72b087842..72a067b5b7bd 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -69,13 +69,10 @@ qtModule {
     if [ -d "$PWD/tools/qmake" ]; then
         QMAKEPATH="$PWD/tools/qmake''${QMAKEPATH:+:}$QMAKEPATH"
     fi
- '';
-
-  qmakeFlags =
-    [
-      # Use system Ninja because bootstrapping it is fragile
-      "WEBENGINE_CONFIG+=use_system_ninja"
-    ] ++ optional enableProprietaryCodecs "WEBENGINE_CONFIG+=use_proprietary_codecs";
+  ''
+  + optionalString (enableProprietaryCodecs) ''
+    qmakeFlags="$qmakeFlags -- -webengine-proprietary-codecs"
+  '';
 
   propagatedBuildInputs = [
     # Image formats
