From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] modemmanager: enable structuredAttrs, modernize
Date: Sat, 12 Dec 2026 15:19:18 +0000
Message-ID: <601400.patch.0a7ce08dfdc5@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/0a7ce08dfdc54d4c487c5b0e17be0b272f8c5b28
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151918.XKzKpVD22Ap2QqmTremt5BHQOQ57UKr6oGnW61Y0DE0@z>

---
 pkgs/by-name/mo/modemmanager/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/modemmanager/package.nix b/pkgs/by-name/mo/modemmanager/package.nix
index a0bfff3f6468..4fd252f5a21d 100644
--- a/pkgs/by-name/mo/modemmanager/package.nix
+++ b/pkgs/by-name/mo/modemmanager/package.nix
@@ -28,9 +28,10 @@
   withPolkit ? lib.meta.availableOn stdenv.hostPlatform polkit,
   systemdLibs,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "modemmanager";
   version = "1.24.2";
 
@@ -38,7 +39,7 @@ stdenv.mkDerivation rec {
     domain = "gitlab.freedesktop.org";
     owner = "mobile-broadband";
     repo = "ModemManager";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-rBLOqpx7Y2BB6/xvhIw+rDEXsLtePhHLBvfpSuJzQik=";
   };
 
@@ -121,11 +122,19 @@ stdenv.mkDerivation rec {
     runHook postInstallCheck
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "WWAN modem manager, part of NetworkManager";
     homepage = "https://www.freedesktop.org/wiki/Software/ModemManager/";
     license = lib.licenses.gpl2Plus;
     teams = [ lib.teams.freedesktop ];
     platforms = lib.platforms.linux;
+    pkgConfigModules = [
+      "mm-glib"
+      "ModemManager"
+    ];
   };
-}
+})
