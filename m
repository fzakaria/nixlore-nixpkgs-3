From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] qt6.qttranslations: build against a build platform qttools
Date: Sun, 09 Aug 2026 12:12:28 +0000
Message-ID: <550761.patch.c9b8b7ceb758@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/c9b8b7ceb758707b5e2fee0795c4f206bae9bb88
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default.nix passed qttranslations a qttools built against a qtbase that
does not itself depend on qttranslations, to break the cycle between the
two.  `.override` drops the splices, though, so the cross build ended up
with the cross built qttools in nativeBuildInputs: a non-runnable
lrelease on $PATH, and a second, unrelated qttools in the closure, there
only to satisfy -DQt6LinguistTools_DIR.

Do the override in the module instead, against pkgsBuildBuild, the way
the other modules reach for a tool they have to run.  The setup hook then
supplies the flag.

Assisted-by: Claude Opus 5 <noreply@anthropic.com>
---
 pkgs/development/libraries/qt-6/default.nix        |  7 +------
 .../libraries/qt-6/modules/qttranslations.nix      | 14 ++++++++++++--
 2 files changed, 13 insertions(+), 8 deletions(-)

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
index db6028f25dd4..0731a0d084ce 100644
--- a/pkgs/development/libraries/qt-6/modules/qttranslations.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
@@ -1,13 +1,23 @@
 {
   qtModule,
   python3,
-  qttools,
+  pkgsBuildBuild,
 }:
 
+let
+  # lrelease has to run here, and it is built against a qtbase whose
+  # translations are this very package, so drop them to break the cycle.  Take
+  # it from pkgsBuildBuild, because `.override` drops the splices and a cross
+  # build would otherwise end up with a qttools it cannot execute.
+  qttoolsBuildBuild = pkgsBuildBuild.qt6.qttools.override {
+    qtbase = pkgsBuildBuild.qt6.qtbase.override { qttranslations = null; };
+    qtdeclarative = null;
+  };
+in
 qtModule {
   pname = "qttranslations";
   nativeBuildInputs = [
-    qttools
+    qttoolsBuildBuild
     # for translations/add_tika_to_ts.py, which generates the translations of
     # the mimetype database; cmake only warns when it is missing
     python3
