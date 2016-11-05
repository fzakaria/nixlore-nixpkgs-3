From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] oxygen: depend on kwayland
Date: Sat, 05 Nov 2016 19:53:40 +0000
Message-ID: <20197.patch.753b0f0828ef@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197/commits/753b0f0828efcf63ca66492482abeece4c40e70b
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87e75a6f88ea7dcf1277d05e71c759336fbee920)
---
 pkgs/desktops/kde-5/plasma/oxygen.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/kde-5/plasma/oxygen.nix b/pkgs/desktops/kde-5/plasma/oxygen.nix
index 3c54055a6336..44a7575526f1 100644
--- a/pkgs/desktops/kde-5/plasma/oxygen.nix
+++ b/pkgs/desktops/kde-5/plasma/oxygen.nix
@@ -1,16 +1,16 @@
-{ plasmaPackage, ecm, ki18n, kcmutils, kconfig
-, kdecoration, kguiaddons, kwidgetsaddons, kservice, kcompletion
-, frameworkintegration, kwindowsystem, makeQtWrapper, qtx11extras
+{
+  plasmaPackage,
+  ecm, makeQtWrapper,
+  frameworkintegration, kcmutils, kcompletion, kconfig, kdecoration, kguiaddons,
+  ki18n, kwidgetsaddons, kservice, kwayland, kwindowsystem, qtx11extras
 }:
 
 plasmaPackage {
   name = "oxygen";
-  nativeBuildInputs = [
-    ecm makeQtWrapper
-  ];
+  nativeBuildInputs = [ ecm makeQtWrapper ];
   propagatedBuildInputs = [
-    kcmutils kconfig kdecoration kguiaddons kwidgetsaddons kservice kcompletion
-    frameworkintegration ki18n kwindowsystem qtx11extras
+    frameworkintegration kcmutils kcompletion kconfig kdecoration kguiaddons
+    ki18n kservice kwayland kwidgetsaddons kwindowsystem qtx11extras
   ];
   postInstall = ''
     wrapQtProgram "$out/bin/oxygen-demo5"
