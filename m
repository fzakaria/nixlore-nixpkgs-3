From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] plasma54.libksysguard: clean up expression
Date: Fri, 30 Oct 2015 21:46:33 +0000
Message-ID: <10731.patch.b9b5b69f114f@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/b9b5b69f114fc3cd97ff9023dc4a6a9d5ad9c2a3
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.4/libksysguard.nix | 36 +++++------------------
 1 file changed, 7 insertions(+), 29 deletions(-)

diff --git a/pkgs/desktops/plasma-5.4/libksysguard.nix b/pkgs/desktops/plasma-5.4/libksysguard.nix
index d36eadb3b4f8..73cb38d89da5 100644
--- a/pkgs/desktops/plasma-5.4/libksysguard.nix
+++ b/pkgs/desktops/plasma-5.4/libksysguard.nix
@@ -1,19 +1,7 @@
-{ plasmaPackage
-, extra-cmake-modules
-, kauth
-, kcompletion
-, kconfigwidgets
-, kcoreaddons
-, kservice
-, kwidgetsaddons
-, kwindowsystem
-, plasma-framework
-, qtscript
-, qtwebkit
-, qtx11extras
-, kconfig
-, ki18n
-, kiconthemes
+{ plasmaPackage, extra-cmake-modules, kauth, kcompletion
+, kconfigwidgets, kcoreaddons, kservice, kwidgetsaddons
+, kwindowsystem, plasma-framework, qtscript, qtwebkit, qtx11extras
+, kconfig, ki18n, kiconthemes
 }:
 
 plasmaPackage {
@@ -22,21 +10,11 @@ plasmaPackage {
     extra-cmake-modules
   ];
   buildInputs = [
-    kauth
-    kcompletion
-    kconfigwidgets
-    kcoreaddons
-    kservice
-    kwidgetsaddons
-    kwindowsystem
-    plasma-framework
-    qtscript
-    qtwebkit
+    kauth kcompletion kconfigwidgets kcoreaddons kservice
+    kwidgetsaddons kwindowsystem plasma-framework qtscript qtwebkit
     qtx11extras
   ];
   propagatedBuildInputs = [
-    kconfig
-    ki18n
-    kiconthemes
+    kconfig ki18n kiconthemes
   ];
 }
