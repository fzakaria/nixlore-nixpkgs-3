From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde qtquick fix
Date: Sun, 24 Jul 2016 15:26:47 +0000
Message-ID: <17235.patch.0b6573d71499@nixpkgs.nixlore.dev>
In-Reply-To: <17235@nixpkgs.nixlore.dev>
References: <17235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17235/commits/0b6573d71499cebe75a3f23dd37df3e7ab400b7d
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/plasma/systemsettings.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/kde-5/plasma/systemsettings.nix b/pkgs/desktops/kde-5/plasma/systemsettings.nix
index 47264cf38fd7..3054507f11c9 100644
--- a/pkgs/desktops/kde-5/plasma/systemsettings.nix
+++ b/pkgs/desktops/kde-5/plasma/systemsettings.nix
@@ -1,6 +1,6 @@
 { plasmaPackage, extra-cmake-modules, kdoctools, kitemviews
 , kcmutils, ki18n, kio, kservice, kiconthemes, kwindowsystem
-, kxmlgui, kdbusaddons, kconfig, khtml, makeQtWrapper
+, kxmlgui, kdbusaddons, kconfig, khtml, makeQtWrapper, qt5
 }:
 
 plasmaPackage {
@@ -14,7 +14,7 @@ plasmaPackage {
   ];
   propagatedBuildInputs = [
     khtml ki18n kio kwindowsystem kitemviews kcmutils kservice kiconthemes
-    kxmlgui kdbusaddons kconfig
+    kxmlgui kdbusaddons kconfig qt5.qtquickcontrols
   ];
   postInstall = ''
     wrapQtProgram "$out/bin/systemsettings5"
