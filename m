From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mobile-broadband-provider-info: add pkg-config module test
Date: Fri, 18 Dec 2026 20:56:37 +0000
Message-ID: <604399.patch.bdbe39a75e34@nixpkgs.nixlore.dev>
In-Reply-To: <604399@nixpkgs.nixlore.dev>
References: <604399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604399/commits/bdbe39a75e3421eee2fc0ea80b9e274fc9e40e39
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mobile-broadband-provider-info/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
index 6ec9ae4e232b..0fd97a7686c0 100644
--- a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
+++ b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
@@ -7,6 +7,7 @@
   libxml2,
   meson,
   ninja,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
     updateScript = gnome.updateScript {
       packageName = "mobile-broadband-provider-info";
     };
@@ -38,5 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.cc-pddc;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "mobile-broadband-provider-info" ];
   };
 })
