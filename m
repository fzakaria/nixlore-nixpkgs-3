From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libcanberra: add pkgConfigModules/testMetaPkgConfig
Date: Mon, 14 Dec 2026 21:31:00 +0000
Message-ID: <602503.patch.1c34de1838f1@nixpkgs.nixlore.dev>
In-Reply-To: <602503@nixpkgs.nixlore.dev>
References: <602503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602503/commits/1c34de1838f124d3be330628e443348b210e7705
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcanberra/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
index d866c26617c4..be075fe6d0c5 100644
--- a/pkgs/by-name/li/libcanberra/package.nix
+++ b/pkgs/by-name/li/libcanberra/package.nix
@@ -15,6 +15,7 @@
   systemdLibs,
   withAlsa ? stdenv.hostPlatform.isLinux,
   alsa-lib,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -76,7 +77,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  passthru = lib.optionalAttrs (gtkSupport != null) {
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  }
+  // lib.optionalAttrs (gtkSupport != null) {
     gtkModule = "/lib/gtk-3.0/";
   };
 
@@ -96,5 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libcanberra" ];
   };
 })
