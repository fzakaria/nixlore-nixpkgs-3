From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plasma-workspace: requires libXtst
Date: Sun, 18 Jun 2017 09:10:31 +0000
Message-ID: <26688.patch.770e010c9665@nixpkgs.nixlore.dev>
In-Reply-To: <26688@nixpkgs.nixlore.dev>
References: <26688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26688/commits/770e010c9665e6444c38504257e33ba1a790ed7f
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/plasma-workspace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
index 8759c7d8c1e7..635bf7081d16 100644
--- a/pkgs/desktops/plasma-5/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
@@ -9,7 +9,7 @@
   kwayland, kwin, kxmlrpcclient, libkscreen, libksysguard, networkmanager-qt,
   phonon, plasma-framework, qtgraphicaleffects, qtquickcontrols,
   qtquickcontrols2, qtscript, qtx11extras, solid, isocodes, libdbusmenu, libSM,
-  libXcursor, pam, wayland
+  libXcursor, libXtst, pam, wayland
 }:
 
 plasmaPackage {
@@ -17,7 +17,7 @@ plasmaPackage {
 
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
-    isocodes libdbusmenu libSM libXcursor pam wayland
+    isocodes libdbusmenu libSM libXcursor libXtst pam wayland
   ];
   propagatedBuildInputs = [
     baloo kactivities kcmutils kconfig kcrash kdbusaddons kdeclarative
