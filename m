From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] procps-ng: add pkgConfigModules/testMetaPkgConfig
Date: Mon, 14 Dec 2026 20:50:04 +0000
Message-ID: <602482.patch.ec929d462c24@nixpkgs.nixlore.dev>
In-Reply-To: <602482@nixpkgs.nixlore.dev>
References: <602482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602482/commits/ec929d462c24b4d702374162e81aa4a12a67986f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/procps-ng/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/procps-ng/package.nix b/pkgs/by-name/pr/procps-ng/package.nix
index 78374bdbbfb1..a64b782babc6 100644
--- a/pkgs/by-name/pr/procps-ng/package.nix
+++ b/pkgs/by-name/pr/procps-ng/package.nix
@@ -19,6 +19,7 @@
 
   binlore,
   procps,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -76,9 +77,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   # no obvious exec in documented arguments; haven't trawled source
   # to figure out what exec binlore hits on
-  passthru.binlore.out = binlore.synthesize procps ''
-    execer cannot bin/{ps,top,free}
-  '';
+  passthru = {
+    binlore.out = binlore.synthesize procps ''
+      execer cannot bin/{ps,top,free}
+    '';
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
 
   meta = {
     homepage = "https://gitlab.com/procps-ng/procps";
@@ -87,5 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ mdaniels5757 ];
+    pkgConfigModules = [ "libproc2" ];
   };
 })
