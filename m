From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] qt6.qttranslations: take qttools as a build input
Date: Sun, 09 Aug 2026 12:12:28 +0000
Message-ID: <550761.patch.56bb216d6c39@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/56bb216d6c3949128d74fa86fdd8e9dc36188c7e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121228.M4Dek2LRLMjq7pElk2JTt3d04-z8nbV0jy31n_GtZek@z>

Assisted-by: Claude Opus 5 <noreply@anthropic.com>
---
 pkgs/development/libraries/qt-6/default.nix     |  7 +------
 .../libraries/qt-6/modules/qttranslations.nix   | 17 ++++++++++++++++-
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index bf478d070d3c..45b30096ffd1 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -108,12 +108,7 @@ let
       qtsvg = callPackage ./modules/qtsvg.nix { };
       qtscxml = callPackage ./modules/qtscxml.nix { };
       qttools = callPackage ./modules/qttools { };
-      qttranslations = callPackage ./modules/qttranslations.nix {
-        qttools = self.qttools.override {
-          qtbase = self.qtbase.override { qttranslations = null; };
-          qtdeclarative = null;
-        };
-      };
+      qttranslations = callPackage ./modules/qttranslations.nix { };
       qtvirtualkeyboard = callPackage ./modules/qtvirtualkeyboard.nix { };
       qtwayland = callPackage ./modules/qtwayland.nix { };
       qtwebchannel = callPackage ./modules/qtwebchannel.nix { };
diff --git a/pkgs/development/libraries/qt-6/modules/qttranslations.nix b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
index db6028f25dd4..882a38b20fb3 100644
--- a/pkgs/development/libraries/qt-6/modules/qttranslations.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
@@ -1,13 +1,28 @@
 {
   qtModule,
   python3,
+  qtbase,
   qttools,
 }:
 
 qtModule {
   pname = "qttranslations";
+  buildInputs = [
+    # Not for its binaries, which a cross build cannot run, but for the Qt build
+    # system it propagates: this module has no qtbase of its own, and only a
+    # cross built one records the QT_HOST_PATH required for a Qt cross build.
+    # The runnable lrelease comes from the build platform, announced by its
+    # setup hook.
+    (qttools.override {
+      # Avoid infinite recursion by not depending on inputs that require
+      # qttranslations:
+      qtbase = qtbase.override {
+        qttranslations = null;
+      };
+      qtdeclarative = null;
+    })
+  ];
   nativeBuildInputs = [
-    qttools
     # for translations/add_tika_to_ts.py, which generates the translations of
     # the mimetype database; cmake only warns when it is missing
     python3
