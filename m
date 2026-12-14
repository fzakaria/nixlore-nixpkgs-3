From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openal-soft: enable structuredAttrs, add cmakeConfigModules/hasCmakeConfigModules
Date: Mon, 14 Dec 2026 21:54:54 +0000
Message-ID: <602509.patch.6682700a4295@nixpkgs.nixlore.dev>
In-Reply-To: <602509@nixpkgs.nixlore.dev>
References: <602509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602509/commits/6682700a4295870fb6a6e65f2110b223e802b950
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openal-soft/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openal-soft/package.nix b/pkgs/by-name/op/openal-soft/package.nix
index 1edaa974cb35..03ff8a341240 100644
--- a/pkgs/by-name/op/openal-soft/package.nix
+++ b/pkgs/by-name/op/openal-soft/package.nix
@@ -51,8 +51,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
@@ -61,12 +67,15 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OpenAL alternative";
     homepage = "https://openal-soft.org/";
     changelog = "https://github.com/kcat/openal-soft/blob/master/ChangeLog";
     license = lib.licenses.lgpl2;
     pkgConfigModules = [ "openal" ];
+    cmakeConfigModules = [ "OpenAL" ];
     maintainers = [ ];
     platforms = lib.platforms.unix;
   };
